meta:
  id: kafka_records
  title: Kafka RECORDS and COMPACT_RECORDS
  license: Apache-2.0
  ks-version: '0.11'
  endian: be
  imports:
    - array_length
    - record_batches
params:
  - id: is_compact
    type: bool
seq:
  - id: len_value
    type: array_length(is_compact)
  - id: value
    type: record_batches
    size: len_value.value
    if: not is_null
instances:
  is_null:
    value: len_value.value < 0
