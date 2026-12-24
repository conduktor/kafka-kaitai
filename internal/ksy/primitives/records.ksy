meta:
  id: records
  title: Kafka records of a decompressed batch
  license: Apache-2.0
  ks-version: '0.11'
  endian: be
  imports:
    - kafka_record
doc: |
  Second pass over a compressed batch of format v2: decompress its compressed_records, then read
  the result with this spec. Kaitai Struct has no built-in decoder for the codecs of Kafka.
params:
  - id: num_entries
    type: s4
    doc: The num_records of the batch.
seq:
  - id: entries
    type: kafka_record
    repeat: expr
    repeat-expr: num_entries
