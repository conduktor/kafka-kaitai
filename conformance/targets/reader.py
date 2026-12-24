# /// script
# requires-python = ">=3.11"
# dependencies = ["kaitaistruct==0.11"]
# ///
"""The reference that the readers of the other languages must match, checked field by field by check.py.

usage: reader.py <corpus.ndjson> <parsers> <input to write> > expected
The input has one line per message: its kind, its API key, its API version and its bytes in hexadecimal.
"""

import base64
import json
import sys

sys.path.insert(0, sys.argv[2])
from kaitaistruct import BytesIO, KaitaiStream
from consumer_subscription import ConsumerSubscription
from kafka_request import KafkaRequest
from kafka_response import KafkaResponse
from record_batches import RecordBatches

KINDS = {"KafkaRequest": "Q", "KafkaResponse": "P", "RecordBatches": "R", "ConsumerSubscription": "S"}


def parse(parser, data, *params):
    parsed = parser(*params, KaitaiStream(BytesIO(data)))
    parsed._read()  # The parsers are compiled without auto-read, for check.py.
    return parsed


def envelope(message):
    raw = isinstance(message.body, bytes)
    assert raw or message.body._io.is_eof(), "unread bytes"
    return f"{message.header.correlation_id} {'raw' if raw else 'parsed'}"


def records(batches):
    out = []
    for entry in batches.entries:
        if not entry.is_complete:
            out.append(f"truncated {len(entry.truncated)}")
            continue
        batch = entry.body.content
        if isinstance(batch, RecordBatches.LegacyMessage):
            out.append(f"legacy {batch.crc} {batch.compression.value}")
            continue
        out.append(f"batch {entry.base_offset} {batch.crc} {batch.compression.value}")
        if batch.compression.value == 0:
            out += [f"{r.offset_delta.value} {r.timestamp_delta.value} {r.value.len_value.value}" for r in batch.records]
    return ",".join(out)


with open(sys.argv[1]) as corpus, open(sys.argv[3], "w") as readers_input:
    for text in corpus:
        line = json.loads(text)
        kind = KINDS.get(line["spec"])
        if kind is None:
            continue
        data = base64.b64decode(line["bytes"])
        key, version = line["params"] or (0, 0)
        readers_input.write(f"{kind} {key} {version} {data.hex() or '-'}\n")
        if kind == "Q":
            print(envelope(parse(KafkaRequest, data).message))
        elif kind == "P":
            print(envelope(parse(KafkaResponse, data, key, version).message))
        elif kind == "S":
            subscription = parse(ConsumerSubscription, data)
            print(f"{subscription.version} {len(subscription.content.topics)}")
        else:
            print(records(parse(RecordBatches, data)))
