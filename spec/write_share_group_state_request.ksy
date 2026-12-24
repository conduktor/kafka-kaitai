# Generated from Apache Kafka 4.4.0, WriteShareGroupStateRequest.json. DO NOT EDIT.
meta:
  id: write_share_group_state_request
  title: Kafka WriteShareGroupStateRequest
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
  - id: group_id
    -orig-id: GroupId
    type: kafka_string(true)
    doc: The group identifier.
  - id: num_topics
    type: array_length(true)
  - id: topics
    -orig-id: Topics
    type: write_state_data(api_version)
    repeat: expr
    repeat-expr: num_topics.value
    doc: The data for the topics.
  - id: num_tagged_fields
    type: unsigned_varint
  - id: tagged_fields
    type: tagged_field
    repeat: expr
    repeat-expr: num_tagged_fields.value
types:
  write_state_data:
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
        type: partition_data(api_version)
        repeat: expr
        repeat-expr: num_partitions.value
        doc: The data for the partitions.
      - id: num_tagged_fields
        type: unsigned_varint
      - id: tagged_fields
        type: tagged_field
        repeat: expr
        repeat-expr: num_tagged_fields.value
  partition_data:
    params:
      - id: api_version
        type: s2
    seq:
      - id: partition
        -orig-id: Partition
        type: s4
        doc: The partition index.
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
        doc: The share-partition start offset, or -1 if the start offset is not being written.
      - id: delivery_complete_count
        -orig-id: DeliveryCompleteCount
        -default: "-1"
        type: s4
        if: api_version >= 1
        doc: The number of offsets greater than or equal to share-partition start offset for which delivery has been completed.
      - id: num_state_batches
        type: array_length(true)
      - id: state_batches
        -orig-id: StateBatches
        type: state_batch
        repeat: expr
        repeat-expr: num_state_batches.value
        doc: The state batches for the share-partition.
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
