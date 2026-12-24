meta:
  id: tagged_field
  title: Kafka tagged field with no known tag
  license: Apache-2.0
  ks-version: '0.11'
  endian: be
  imports:
    - unsigned_varint
seq:
  - id: tag
    type: unsigned_varint
  - id: len_data
    type: unsigned_varint
  - id: data
    size: len_data.value
