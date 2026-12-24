# Generated from Apache Kafka 4.4.0, ReadShareGroupStateSummaryResponse.json. DO NOT EDIT.
meta:
  id: read_share_group_state_summary_response
  title: Kafka ReadShareGroupStateSummaryResponse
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

  Version 1 introduces DeliveryCompleteCount (KIP-1226).
params:
  - id: api_version
    type: s2
seq:
  - id: num_results
    type: array_length(true)
  - id: results
    -orig-id: Results
    type: read_state_summary_result(api_version)
    repeat: expr
    repeat-expr: num_results.value
    doc: The read results.
  - id: num_tagged_fields
    type: unsigned_varint
  - id: tagged_fields
    type: tagged_field
    repeat: expr
    repeat-expr: num_tagged_fields.value
types:
  read_state_summary_result:
    params:
      - id: api_version
        type: s2
    seq:
      - id: topic_id
        -orig-id: TopicId
        size: 16
        doc: The topic identifier. UUID.
      - id: num_partitions
        type: array_length(true)
      - id: partitions
        -orig-id: Partitions
        type: partition_result(api_version)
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
    params:
      - id: api_version
        type: s2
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
      - id: state_epoch
        -orig-id: StateEpoch
        type: s4
        doc: The state epoch of the share-partition.
      - id: leader_epoch
        -orig-id: LeaderEpoch
        type: s4
        doc: The leader epoch of the share-partition.
      - id: start_offset
        -orig-id: StartOffset
        type: s8
        doc: The share-partition start offset.
      - id: delivery_complete_count
        -orig-id: DeliveryCompleteCount
        -default: "-1"
        type: s4
        if: api_version >= 1
        doc: The number of offsets greater than or equal to share-partition start offset for which delivery has been completed.
      - id: num_tagged_fields
        type: unsigned_varint
      - id: tagged_fields
        type: tagged_field
        repeat: expr
        repeat-expr: num_tagged_fields.value
