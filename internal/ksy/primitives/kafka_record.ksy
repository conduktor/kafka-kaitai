meta:
  id: kafka_record
  title: Kafka record, format v2
  license: Apache-2.0
  ks-version: '0.11'
  endian: be
  imports:
    - varint
doc-ref: https://kafka.apache.org/documentation/#record
seq:
  - id: len_body
    type: varint
  - id: attributes
    type: s1
  - id: timestamp_delta
    type: varint
  - id: offset_delta
    type: varint
  - id: key
    type: varint_bytes
  - id: value
    type: varint_bytes
  - id: num_headers
    type: varint
  - id: headers
    type: record_header
    repeat: expr
    repeat-expr: num_headers.value
types:
  record_header:
    seq:
      - id: key
        type: varint_bytes
        doc: UTF-8 string, never null.
      - id: value
        type: varint_bytes
  varint_bytes:
    seq:
      - id: len_value
        type: varint
      - id: value
        size: len_value.value
        if: not is_null
    instances:
      is_null:
        value: len_value.value < 0
