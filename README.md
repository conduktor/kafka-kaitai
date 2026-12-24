# kafka-kaitai

Automatically generated, language-independent binary specifications for the Apache Kafka protocol.

Kafka's own message definitions (JSON, inside the `kafka-clients` jar) → [Kaitai Struct](https://kaitai.io) specs → parsers in any Kaitai language.

`spec/` = Kafka 4.4.0:

| Spec | Reads |
|---|---|
| `kafka_request` | a request frame: size, header, body |
| `kafka_response` | a response frame; params: API key + version of its request |
| `fetch_request`, `metadata_response`, … | one message; param: `api_version` |
| `record_batches` | records: v2, legacy v0/v1, cut last batch |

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

- compressed batches: header parsed, records left as raw bytes
- JavaScript numbers: exact up to 53 bits, larger int64 are rounded
- `bytes` fields with their own format (JoinGroup metadata, SyncGroup assignment) stay raw → 2-byte version, then `consumer_protocol_subscription` or `consumer_protocol_assignment`
- read only: writing with Kaitai is untested

## License

Apache-2.0. Field docs and version notes come from Apache Kafka, see `NOTICE`.
