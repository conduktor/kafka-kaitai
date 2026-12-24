# Generated from Apache Kafka 4.4.0, DescribeShareGroupOffsetsRequest.json. DO NOT EDIT.
meta:
  id: describe_share_group_offsets_request
  title: Kafka DescribeShareGroupOffsetsRequest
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

  Version 1 introduces Lag in the response (KIP-1226).
params:
  - id: api_version
    type: s2
seq:
  - id: num_groups
    type: array_length(true)
  - id: groups
    -orig-id: Groups
    type: describe_share_group_offsets_request_group
    repeat: expr
    repeat-expr: num_groups.value
    doc: The groups to describe offsets for.
  - id: num_tagged_fields
    type: unsigned_varint
  - id: tagged_fields
    type: tagged_field
    repeat: expr
    repeat-expr: num_tagged_fields.value
types:
  describe_share_group_offsets_request_group:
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
        type: describe_share_group_offsets_request_topic
        repeat: expr
        repeat-expr: num_topics.value
        if: num_topics.value >= 0
        doc: The topics to describe offsets for, or null for all topic-partitions. Nullable.
      - id: num_tagged_fields
        type: unsigned_varint
      - id: tagged_fields
        type: tagged_field
        repeat: expr
        repeat-expr: num_tagged_fields.value
  describe_share_group_offsets_request_topic:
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
        type: s4
        repeat: expr
        repeat-expr: num_partitions.value
        doc: The partitions.
      - id: num_tagged_fields
        type: unsigned_varint
      - id: tagged_fields
        type: tagged_field
        repeat: expr
        repeat-expr: num_tagged_fields.value
