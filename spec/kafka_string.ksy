meta:
  id: kafka_string
  title: Kafka STRING, NULLABLE_STRING, COMPACT_STRING and COMPACT_NULLABLE_STRING
  license: Apache-2.0
  ks-version: '0.11'
  endian: be
  imports:
    - unsigned_varint
params:
  - id: is_compact
    type: bool
seq:
  - id: len_compact
    type: unsigned_varint
    if: is_compact
  - id: len_classic
    type: s2
    if: not is_compact
  - id: value
    type: str
    size: len_value
    encoding: UTF-8
    if: not is_null
instances:
  len_value:
    value: 'is_compact ? (len_compact.value - 1).as<s4> : len_classic.as<s4>'
  is_null:
    value: len_value < 0
