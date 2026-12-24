meta:
  id: kafka_bytes
  title: Kafka BYTES, NULLABLE_BYTES, COMPACT_BYTES and COMPACT_NULLABLE_BYTES
  license: Apache-2.0
  ks-version: '0.11'
  endian: be
  imports:
    - array_length
params:
  - id: is_compact
    type: bool
seq:
  - id: len_value
    type: array_length(is_compact)
  - id: value
    size: len_value.value
    if: not is_null
instances:
  is_null:
    value: len_value.value < 0
