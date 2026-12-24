# Generated from Apache Kafka 4.4.0, OffsetDeleteRequest.json. DO NOT EDIT.
meta:
  id: offset_delete_request
  title: Kafka OffsetDeleteRequest
  license: Apache-2.0
  ks-version: "0.11"
  imports:
    - array_length
    - kafka_string
  endian: be
doc: |-
  Valid versions: 0.
  Flexible versions: none.
params:
  - id: api_version
    type: s2
seq:
  - id: group_id
    -orig-id: GroupId
    -entity-type: groupId
    type: kafka_string(false)
    doc: The unique group identifier.
  - id: num_topics
    type: array_length(false)
  - id: topics
    -orig-id: Topics
    type: offset_delete_request_topic
    repeat: expr
    repeat-expr: num_topics.value
    doc: The topics to delete offsets for.
types:
  offset_delete_request_topic:
    seq:
      - id: name
        -orig-id: Name
        -entity-type: topicName
        type: kafka_string(false)
        doc: The topic name.
      - id: num_partitions
        type: array_length(false)
      - id: partitions
        -orig-id: Partitions
        type: offset_delete_request_partition
        repeat: expr
        repeat-expr: num_partitions.value
        doc: Each partition to delete offsets for.
  offset_delete_request_partition:
    seq:
      - id: partition_index
        -orig-id: PartitionIndex
        type: s4
        doc: The partition index.
