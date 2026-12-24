meta:
  id: array_length
  title: Kafka ARRAY and COMPACT_ARRAY length
  license: Apache-2.0
  ks-version: '0.11'
  endian: be
  imports:
    - unsigned_varint
doc: Number of elements of an array, -1 when the array is null.
params:
  - id: is_compact
    type: bool
seq:
  - id: compact
    type: unsigned_varint
    if: is_compact
  - id: classic
    type: s4
    if: not is_compact
instances:
  value:
    value: 'is_compact ? (compact.value - 1).as<s4> : classic.as<s4>'
