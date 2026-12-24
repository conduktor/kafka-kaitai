# Generated from Apache Kafka 4.4.0, ReadShareGroupStateResponse.json. DO NOT EDIT.
meta:
  id: read_share_group_state_response
  title: Kafka ReadShareGroupStateResponse
  license: Apache-2.0
  ks-version: "0.11"
  imports:
    - array_length
    - kafka_string
    - tagged_field
    - unsigned_varint
  endian: be
doc: |-
  Valid versions: 0.
  Flexible versions: 0+.
params:
  - id: api_version
    type: s2
seq:
  - id: num_results
    type: array_length(true)
  - id: results
    -orig-id: Results
    type: read_state_result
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
  read_state_result:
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
      - id: state_epoch
        -orig-id: StateEpoch
        type: s4
        doc: The state epoch of the share-partition.
      - id: start_offset
        -orig-id: StartOffset
        type: s8
        doc: The share-partition start offset, which can be -1 if it is not yet initialized.
      - id: num_state_batches
        type: array_length(true)
      - id: state_batches
        -orig-id: StateBatches
        type: state_batch
        repeat: expr
        repeat-expr: num_state_batches.value
        doc: The state batches for this share-partition.
      - id: num_tagged_fields
        type: unsigned_varint
      - id: tagged_fields
        type: tagged_field
        repeat: expr
        repeat-expr: num_tagged_fields.value
  state_batch:
    seq:
      - id: first_offset
        -orig-id: FirstOffset
        type: s8
        doc: The first offset of this state batch.
      - id: last_offset
        -orig-id: LastOffset
        type: s8
        doc: The last offset of this state batch.
      - id: delivery_state
        -orig-id: DeliveryState
        type: s1
        doc: The delivery state - 0:Available,2:Acked,4:Archived.
      - id: delivery_count
        -orig-id: DeliveryCount
        type: s2
        doc: The delivery count.
      - id: num_tagged_fields
        type: unsigned_varint
      - id: tagged_fields
        type: tagged_field
        repeat: expr
        repeat-expr: num_tagged_fields.value
