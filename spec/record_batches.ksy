meta:
  id: record_batches
  title: Kafka record batches
  license: Apache-2.0
  ks-version: '0.11'
  endian: be
  imports:
    - varint
doc: |
  Record batches up to the end of the stream: the content of a RECORDS field, or of a log segment
  file. A Fetch response may cut the last batch, because the broker copies up to a byte limit.

  Kafka does not define this format in its JSON files, so this spec is written by hand.
doc-ref: https://kafka.apache.org/documentation/#recordbatch
seq:
  - id: entries
    type: entry(_io.size - _io.pos)
    repeat: eos
types:
  entry:
    params:
      - id: len_available
        type: s8
    seq:
      - id: base_offset
        type: s8
        if: has_header
      - id: len_body
        type: s4
        if: has_header
      - id: body
        type: body
        size: len_body.as<s8>
        if: is_complete
      - id: truncated
        size-eos: true
        if: not is_complete
    instances:
      has_header:
        value: len_available >= 12
      is_complete:
        value: has_header and len_body >= 5 and len_body.as<s8> <= len_available - 12
  body:
    seq:
      - id: content
        size-eos: true
        type:
          switch-on: magic
          cases:
            0: legacy_message(false)
            1: legacy_message(true)
            2: record_batch
    instances:
      magic:
        pos: 4
        type: s1
        doc: Format version, at the same position in every format.
  record_batch:
    doc: Format v2, used since Kafka 0.11.
    seq:
      - id: partition_leader_epoch
        type: s4
      - id: magic
        type: s1
      - id: crc
        type: u4
        doc: CRC-32C of everything after this field.
      - id: attributes
        type: s2
      - id: last_offset_delta
        type: s4
      - id: base_timestamp
        type: s8
      - id: max_timestamp
        type: s8
      - id: producer_id
        type: s8
      - id: producer_epoch
        type: s2
      - id: base_sequence
        type: s4
      - id: num_records
        type: s4
      - id: records
        type: record
        repeat: expr
        repeat-expr: num_records
        if: compression == compression_type::none
      - id: compressed_records
        size-eos: true
        if: compression != compression_type::none
    instances:
      compression:
        value: (attributes & 7).as<s4>
        enum: compression_type
      is_log_append_time:
        value: (attributes & 8) != 0
      is_transactional:
        value: (attributes & 16) != 0
      is_control:
        value: (attributes & 32) != 0
      has_delete_horizon:
        value: (attributes & 64) != 0
        doc: If set, base_timestamp is the delete horizon of the batch (KIP-534).
  record:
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
  legacy_message:
    doc: |
      Formats v0 and v1, used before Kafka 0.11. When compressed, the value holds a nested
      message set.
    params:
      - id: has_timestamp
        type: bool
    seq:
      - id: crc
        type: u4
        doc: CRC-32 of everything after this field.
      - id: magic
        type: s1
      - id: attributes
        type: s1
      - id: timestamp
        type: s8
        if: has_timestamp
      - id: key
        type: legacy_bytes
      - id: value
        type: legacy_bytes
    instances:
      compression:
        value: (attributes & 7).as<s4>
        enum: compression_type
      is_log_append_time:
        value: (attributes & 8) != 0
  legacy_bytes:
    seq:
      - id: len_value
        type: s4
      - id: value
        size: len_value
        if: not is_null
    instances:
      is_null:
        value: len_value < 0
enums:
  compression_type:
    0: none
    1: gzip
    2: snappy
    3: lz4
    4: zstd
