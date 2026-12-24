# /// script
# requires-python = ">=3.11"
# dependencies = ["kaitaistruct==0.11", "cramjam==2.15.1"]
# ///
"""Reads the corpus written by Kafka with the parsers compiled from the specs, and compares every field.

usage: check.py <corpus.ndjson> <directory of the Python parsers, compiled with --read-pos>
"""

import base64
import collections
import importlib
import inspect
import json
import pathlib
import sys

from kaitaistruct import KaitaiStream, KaitaiStruct, BytesIO

sys.path.insert(0, str(pathlib.Path(__file__).parent.parent / "examples"))
from decompress import decompress

UNKNOWN_TAG = 1000

# Kafka wrote a wrong LZ4 header checksum in format v0 (KAFKA-3160), which LZ4 libraries reject.
LZ4_V0 = (0, 3)

# Types that carry a length: they have no counterpart in the JSON of Kafka.
LENGTHS = {"ArrayLength", "UnsignedVarint"}

seen_fields = collections.defaultdict(set)
unknown_tags = 0


class Mismatch(Exception):
    pass


def check(condition, *context):
    if not condition:
        raise Mismatch(" ".join(str(c) for c in context))


def snake(name):
    """Same rule as MessageGenerator.toSnakeCase in Kafka."""
    out, after_upper = "", True
    for c in name:
        out += "_" + c.lower() if c.isupper() and not after_upper else c.lower()
        after_upper = c.isupper()
    return out


def load(name):
    module = snake(name)
    return getattr(importlib.import_module(module), "".join(w.capitalize() for w in module.split("_")))


def fields_of(struct):
    """The fields read in place, then those found in known tags, by lower case name without underscore."""
    global unknown_tags
    fields = {}

    def add(owner):
        for name in owner.SEQ_FIELDS:
            value = getattr(owner, name, None)
            if value is None:
                continue
            seen_fields[type(owner)].add(name)
            if name == "tagged_fields" or name.endswith("_presence") or type(value).__name__ in LENGTHS:
                continue
            key = name.replace("_", "")
            check(key not in fields, "duplicate field", name)
            fields[key] = value

    add(struct)
    for tagged in getattr(struct, "tagged_fields", None) or []:
        seen_fields[type(tagged)].update(tagged.SEQ_FIELDS)
        content = tagged.content if hasattr(tagged, "content") else tagged.data
        if isinstance(content, bytes):
            check(tagged.tag.value == UNKNOWN_TAG, "tag", tagged.tag.value, "was not recognized")
            unknown_tags += 1
        else:
            check(content._io.is_eof(), "tag", tagged.tag.value, "has unread bytes")
            add(content)
    return fields


def compare_struct(expected, struct, path):
    fields = fields_of(struct)
    for name, value in expected.items():
        records = name.removesuffix("SizeInBytes")
        if records != name and name.lower() not in fields:
            actual = fields.pop(records.lower()).value
            check(actual._io.size() == value, path, name, actual._io.size(), "!=", value)
        else:
            compare(value, fields.pop(name.lower(), None), struct, f"{path}.{name}")
    check(not fields, path, "has fields that Kafka does not read:", list(fields))


def compare(expected, actual, owner, path):
    kind = type(actual).__name__
    if expected is None:
        if actual is None:
            # A null array or struct is skipped, but its marker must be there.
            name = snake(path.rsplit(".", 1)[1])
            length, presence = getattr(owner, f"num_{name}", None), getattr(owner, f"{name}_presence", None)
            check(length is not None and length.value == -1 or presence == -1, path, "is missing instead of null")
        else:
            check(actual.is_null, path, "is not null")
    elif actual is None:
        raise Mismatch(f"{path} is missing, expected {expected!r}")
    elif isinstance(expected, bool):
        check((actual != 0) == expected, path, actual, "!=", expected)
    elif isinstance(expected, dict):
        compare_struct(expected, actual, path)
    elif isinstance(expected, list):
        check(len(actual) == len(expected), path, "has", len(actual), "elements, expected", len(expected))
        for i, (e, a) in enumerate(zip(expected, actual)):
            compare(e, a, owner, f"{path}[{i}]")
    elif kind == "KafkaString":
        check(actual.value == expected, path, actual.value, "!=", expected)
    elif kind == "KafkaBytes":
        check(actual.value == base64.b64decode(expected), path, "bytes differ")
    elif isinstance(actual, bytes):
        uuid = base64.urlsafe_b64encode(actual).decode().rstrip("=")
        check(uuid == expected, path, uuid, "!=", expected)
    else:
        check(actual == expected, path, actual, "!=", expected)


def compare_envelope(expected, envelope):
    message = envelope.message
    compare_struct(expected["header"], message.header, "header")
    if expected["body"] is None:
        check(isinstance(message.body, bytes), "an unsupported body must stay raw")
    else:
        check(not isinstance(message.body, bytes), "the body was not recognized")
        check(message.body._io.is_eof(), "the body has unread bytes")
        compare_struct(expected["body"], message.body, "body")


def parse(spec, data, *params):
    parsed = load(spec)(*params, KaitaiStream(BytesIO(data)))
    parsed._read()
    check(parsed._io.is_eof(), parsed._io.size() - parsed._io.pos(), "bytes left unread")
    return parsed


def compare_records(expected, records):
    complete = [e for e in records.entries if e.is_complete]
    truncated = [e for e in records.entries if not e.is_complete]
    check(len(complete) == len(expected["batches"]), len(complete), "batches")
    for batch, entry in zip(expected["batches"], complete):
        compare_batch(batch, entry, entry.body.content)
    left = sum(len(e.truncated) + (12 if e.has_header else 0) for e in truncated)
    check(len(truncated) <= 1 and left == expected["truncatedBytes"], left, "truncated bytes")


def compare_batch(expected, entry, batch):
    is_v2 = expected["magic"] == 2
    check(batch._io.is_eof(), "a batch has unread bytes")
    actual = {
        "magic": batch.magic,
        "compression": batch.compression.value,
        "checksum": batch.crc,
        "logAppendTime": batch.is_log_append_time,
    }
    if is_v2:
        actual |= {
            "baseOffset": entry.base_offset,
            "lastOffset": entry.base_offset + batch.last_offset_delta,
            "maxTimestamp": batch.max_timestamp,
            "partitionLeaderEpoch": batch.partition_leader_epoch,
            "producerId": batch.producer_id,
            "producerEpoch": batch.producer_epoch,
            "baseSequence": batch.base_sequence,
            "transactional": batch.is_transactional,
            "control": batch.is_control,
            "count": batch.num_records,
        }
    if (batch.magic, batch.compression.value) == LZ4_V0:
        expected = {k: v for k, v in expected.items() if k != "records"}
    else:
        actual["records"] = v2_records(entry, batch) if is_v2 else legacy_records(entry, batch)
    check(actual == expected, "batch", actual, "!=", expected)


def encoded(field):
    return None if field.is_null else base64.b64encode(field.value).decode()


def v2_records(entry, batch):
    codec, records = batch.compression.value, getattr(batch, "records", None)
    if codec != 0:
        records = parse("Records", decompress(codec, batch.compressed_records), batch.num_records).entries
    return [v2_record(entry, batch, r) for r in records]


def legacy_records(entry, message):
    codec = message.compression.value
    if codec == 0:
        return [legacy_record(entry.base_offset, message)]
    inner = parse("RecordBatches", decompress(codec, message.value.value)).entries
    # Since v1 the offsets inside are relative, and the message around has the last one.
    base = entry.base_offset - inner[-1].base_offset if message.magic == 1 else 0
    return [legacy_record(base + e.base_offset, e.body.content) for e in inner]


def v2_record(entry, batch, record):
    out = {
        "offset": entry.base_offset + record.offset_delta.value,
        "key": encoded(record.key),
        "value": encoded(record.value),
        "headers": [[h.key.value.decode(), encoded(h.value)] for h in record.headers],
    }
    if not batch.is_log_append_time:
        out["timestamp"] = batch.base_timestamp + record.timestamp_delta.value
    return out


def legacy_record(offset, message):
    return {
        "offset": offset,
        "timestamp": message.timestamp if message.magic == 1 else -1,
        "key": encoded(message.key),
        "value": encoded(message.value),
        "headers": [],
    }


def compare_line(line):
    parsed = parse(line["spec"], base64.b64decode(line["bytes"]), *line["params"])
    if line["spec"] in ("KafkaRequest", "KafkaResponse"):
        compare_envelope(line["expected"], parsed)
    elif line["spec"] == "RecordBatches":
        compare_records(line["expected"], parsed)
    else:
        compare_struct(line["expected"], parsed, line["spec"])


def never_read(parsers):
    """Fields of the message specs that no line of the corpus contained."""
    for path in sorted(parsers.glob("*.py")):
        classes = [c for _, c in inspect.getmembers(importlib.import_module(path.stem), inspect.isclass)]
        for cls in classes:
            if cls.__module__ != path.stem or not issubclass(cls, KaitaiStruct):
                continue
            nested = [c for _, c in inspect.getmembers(cls, inspect.isclass) if hasattr(c, "SEQ_FIELDS")]
            if any(p == "api_version" for p in inspect.signature(cls.__init__).parameters) and path.stem != "kafka_response":
                for c in [cls, *nested]:
                    for name in c.SEQ_FIELDS:
                        if name not in seen_fields[c]:
                            yield f"{c.__qualname__}.{name}"


def main(corpus, parsers):
    sys.path.insert(0, str(parsers))
    failures = 0
    lines = collections.Counter()
    with open(corpus) as f:
        for text in f:
            line = json.loads(text)
            lines[line["spec"]] += 1
            try:
                compare_line(line)
            except Exception as e:  # A parser can raise anything on a wrong spec.
                failures += 1
                if failures <= 20:
                    print(f"FAIL {line['spec']}{line['params']}: {type(e).__name__}: {str(e)[:400]}")
    missed = list(never_read(parsers))
    for name in missed[:20]:
        print("NEVER READ", name)
    print(f"{sum(lines.values())} messages of {len(lines)} specs, {failures} failures, "
          f"{sum(map(len, seen_fields.values()))} fields read, {len(missed)} never read, {unknown_tags} unknown tags")
    return failures or missed


if __name__ == "__main__":
    sys.exit(1 if main(sys.argv[1], pathlib.Path(sys.argv[2])) else 0)
