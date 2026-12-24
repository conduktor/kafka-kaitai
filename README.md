# kafka-kaitai

Automatically generated, language-independent binary specifications for the Apache Kafka protocol.

Kafka's own message definitions (JSON, inside the `kafka-clients` jar) → [Kaitai Struct](https://kaitai.io) specs → parsers in any Kaitai language.

## Kaitai Struct in one example

Describe a binary format once, in YAML → a compiler writes the parser: Python, Java, Go, JavaScript, Rust, C++, C#, Ruby…

Extract of [spec/heartbeat_request.ksy](spec/heartbeat_request.ksy), what a consumer sends to stay in its group:

```yaml
params:
  - id: api_version
    type: s2
seq:
  - id: group_id
    type: kafka_string(api_version >= 4)   # compact encoding since v4
  - id: generation_id
    type: s4                               # signed, 4 bytes
  - id: member_id
    type: kafka_string(api_version >= 4)
  - id: group_instance_id
    type: kafka_string(api_version >= 4)
    if: api_version >= 3                   # absent before v3
```

```sh
kaitai-struct-compiler --target python --outdir parsers spec/heartbeat_request.ksy
```

Bytes in, fields out:

```python
from kaitaistruct import BytesIO, KaitaiStream
from heartbeat_request import HeartbeatRequest

data = bytes.fromhex("0006 6f7264657273 0000002a 0003 632d31 ffff")
heartbeat = HeartbeatRequest(3, KaitaiStream(BytesIO(data)))  # api_version = 3

heartbeat.group_id.value             # 'orders'
heartbeat.generation_id              # 42
heartbeat.member_id.value            # 'c-1'
heartbeat.group_instance_id.is_null  # True
```

Same spec with `--target java` → `new HeartbeatRequest(stream, (short) 3).groupId().value()`.

## Specs

`spec/` = Kafka 4.4.0:

| Spec | Reads |
|---|---|
| `kafka_request` | a request frame: size, header, body |
| `kafka_response` | a response frame; params: API key + version of its request |
| `fetch_request`, `metadata_response`, … | one message; param: `api_version` |
| `record_batches` | records: v2, legacy v0/v1, cut last batch |
| `records` | a decompressed batch; param: its number of records |
| `consumer_subscription`, `consumer_assignment` | `metadata` of JoinGroup, `assignment` of SyncGroup |

## Use

```sh
brew install kaitai-struct-compiler just uv
kaitai-struct-compiler --target python --outdir parsers spec/*.ksy   # --outdir: the launcher eats -d
```

```python
from kaitaistruct import BytesIO, KaitaiStream
from kafka_request import KafkaRequest
from kafka_response import KafkaResponse

request = KafkaRequest.from_bytes(request_frame).message
print(request.api_key, request.api_version, request.header.correlation_id, request.body)

stream = KaitaiStream(BytesIO(response_frame))
response = KafkaResponse(request.api_key, request.api_version, stream).message
```

- Unknown API key or version → `body` = raw bytes, no error
- string, bytes, records → `.is_null`, then `.value`
- null array or struct → absent field; its `num_x` is -1, or its `x_presence` is negative
- bool → `u1`; UUID → 16 bytes
- compressed batch → decompress `compressed_records`, then `records`. All codecs: [examples/decompress.py](examples/decompress.py)
- JoinGroup, SyncGroup bytes → `consumer_*` specs, only if `protocol_type` = `consumer`. Connect and others: own format, stays raw
  - `protocol_type` missing before SyncGroup v5, JoinGroup response v7 → depends on the group
- JavaScript → int64 above 2^53 rounded by the Kaitai runtime. Exact with BigInt: [examples/bigint.js](examples/bigint.js)
- tagged fields → `tagged_fields[].content`, typed when the tag is known. Absent tag = `-default` in the spec

## Generate

```sh
just generate          # rewrites spec/
just generate 3.9.1    # another release
```

Kafka 4.x dropped old API versions. Need Fetch v0-3? → generate from 3.9.

Never edit `spec/`. By hand: `internal/ksy/primitives/` only (varints, strings, record batches), because Kafka has no JSON for them.

## Test

```sh
just test       # needs JDK 17+, Maven
just targets    # + the toolchains of each language
```

- `test`: Kafka's Java classes write random messages, every message × every version. Python parsers read them back, field by field. A field never read = failure
- `targets`: the Kaitai compiler can succeed and still emit code that does not build, or that reads wrong. So: real toolchains
  - same reads as Python: Java, Go, JavaScript, Ruby, Rust
  - builds only: C++, C#, PHP

## Limits

- no decompression inside the specs: Kaitai has none for these codecs, and its Go target silently skips a custom one
- LZ4 in format v0 (before Kafka 0.10): wrong checksum written by Kafka (KAFKA-3160) → LZ4 libraries refuse it
- read only: writing with Kaitai is untested

## License

Apache-2.0. Field docs and version notes come from Apache Kafka, see `NOTICE`.

Apache Kafka is a trademark of the Apache Software Foundation, which does not endorse this project.
