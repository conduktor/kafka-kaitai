# Generated from Apache Kafka 4.4.0, AlterShareGroupOffsetsRequest.json. DO NOT EDIT.
meta:
  id: alter_share_group_offsets_request
  title: Kafka AlterShareGroupOffsetsRequest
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
    -entity-type: groupId
    type: kafka_string(true)
    doc: The group identifier.
  - id: num_topics
    type: array_length(true)
  - id: topics
    -orig-id: Topics
    type: alter_share_group_offsets_request_topic
    repeat: expr
    repeat-expr: num_topics.value
    doc: The topics to alter offsets for.
  - id: num_tagged_fields
    type: unsigned_varint
  - id: tagged_fields
    type: tagged_field
    repeat: expr
    repeat-expr: num_tagged_fields.value
types:
  alter_share_group_offsets_request_topic:
    seq:
      - id: topic_name
        -orig-id: TopicName
        -entity-type: topicName
        type: kafka_string(true)
        doc: The topic name.
      - id: num_partitions
        type: array_length(true)
      - id: partitions
        -orig-id: Partitions
        type: alter_share_group_offsets_request_partition
        repeat: expr
        repeat-expr: num_partitions.value
        doc: Each partition to alter offsets for.
      - id: num_tagged_fields
        type: unsigned_varint
      - id: tagged_fields
        type: tagged_field
        repeat: expr
        repeat-expr: num_tagged_fields.value
  alter_share_group_offsets_request_partition:
    seq:
      - id: partition_index
        -orig-id: PartitionIndex
        type: s4
        doc: The partition index.
      - id: start_offset
        -orig-id: StartOffset
        type: s8
        doc: The share-partition start offset.
      - id: num_tagged_fields
        type: unsigned_varint
      - id: tagged_fields
        type: tagged_field
        repeat: expr
        repeat-expr: num_tagged_fields.value
