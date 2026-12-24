# Generated from Apache Kafka 4.4.0, InitializeShareGroupStateRequest.json. DO NOT EDIT.
meta:
  id: initialize_share_group_state_request
  title: Kafka InitializeShareGroupStateRequest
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
  - id: group_id
    -orig-id: GroupId
    type: kafka_string(true)
    doc: The group identifier.
  - id: num_topics
    type: array_length(true)
  - id: topics
    -orig-id: Topics
    type: initialize_state_data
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
  initialize_state_data:
    seq:
      - id: topic_id
        -orig-id: TopicId
        size: 16
        doc: The topic identifier. UUID.
      - id: num_partitions
        type: array_length(true)
      - id: partitions
        -orig-id: Partitions
        type: partition_data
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
    seq:
      - id: partition
        -orig-id: Partition
        type: s4
        doc: The partition index.
      - id: state_epoch
        -orig-id: StateEpoch
        type: s4
        doc: The state epoch for this share-partition.
      - id: start_offset
        -orig-id: StartOffset
        type: s8
        doc: The share-partition start offset, or -1 if the start offset is not being initialized.
      - id: num_tagged_fields
        type: unsigned_varint
      - id: tagged_fields
        type: tagged_field
        repeat: expr
        repeat-expr: num_tagged_fields.value
