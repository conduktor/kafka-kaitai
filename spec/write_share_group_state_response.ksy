# Generated from Apache Kafka 4.4.0, WriteShareGroupStateResponse.json. DO NOT EDIT.
meta:
  id: write_share_group_state_response
  title: Kafka WriteShareGroupStateResponse
  license: Apache-2.0
  ks-version: "0.11"
  imports:
    - array_length
    - kafka_string
    - tagged_field
    - unsigned_varint
  endian: be
doc: |-
  Valid versions: 0-1.
  Flexible versions: 0+.

  Version 0 is the initial version (KIP-932).

  Version 1 introduces DeliveryCompleteCount in the request (KIP-1226).
params:
  - id: api_version
    type: s2
seq:
  - id: num_results
    type: array_length(true)
  - id: results
    -orig-id: Results
    type: write_state_result
    repeat: expr
    repeat-expr: num_results.value
    doc: The write results.
  - id: num_tagged_fields
    type: unsigned_varint
  - id: tagged_fields
    type: tagged_field
    repeat: expr
    repeat-expr: num_tagged_fields.value
types:
  write_state_result:
    seq:
      - id: topic_id
        -orig-id: TopicId
        size: 16
        doc: The topic identifier. UUID.
      - id: num_partitions
        type: array_length(true)
      - id: partitions
        -orig-id: Partitions
        type: partition_result
        repeat: expr
        repeat-expr: num_partitions.value
        doc: The results for the partitions.
      - id: num_tagged_fields
        type: unsigned_varint
      - id: tagged_fields
        type: tagged_field
        repeat: expr
        repeat-expr: num_tagged_fields.value
  partition_result:
    seq:
      - id: partition
        -orig-id: Partition
        type: s4
        doc: The partition index.
      - id: error_code
        -orig-id: ErrorCode
        type: s2
        doc: The error code, or 0 if there was no error.
      - id: error_message
        -orig-id: ErrorMessage
        -default: "null"
        type: kafka_string(true)
        doc: The error message, or null if there was no error. Nullable.
      - id: num_tagged_fields
        type: unsigned_varint
      - id: tagged_fields
        type: tagged_field
        repeat: expr
        repeat-expr: num_tagged_fields.value
