# Generated from Apache Kafka 4.4.0, DescribeShareGroupOffsetsResponse.json. DO NOT EDIT.
meta:
  id: describe_share_group_offsets_response
  title: Kafka DescribeShareGroupOffsetsResponse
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

  Version 1 introduces Lag (KIP-1226).
params:
  - id: api_version
    type: s2
seq:
  - id: throttle_time_ms
    -orig-id: ThrottleTimeMs
    type: s4
    doc: The duration in milliseconds for which the request was throttled due to a quota violation, or zero if the request did not violate any quota.
  - id: num_groups
    type: array_length(true)
  - id: groups
    -orig-id: Groups
    type: describe_share_group_offsets_response_group(api_version)
    repeat: expr
    repeat-expr: num_groups.value
    doc: The results for each group.
  - id: num_tagged_fields
    type: unsigned_varint
  - id: tagged_fields
    type: tagged_field
    repeat: expr
    repeat-expr: num_tagged_fields.value
types:
  describe_share_group_offsets_response_group:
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
        type: describe_share_group_offsets_response_topic(api_version)
        repeat: expr
        repeat-expr: num_topics.value
        doc: The results for each topic.
      - id: error_code
        -orig-id: ErrorCode
        type: s2
        doc: The group-level error code, or 0 if there was no error.
      - id: error_message
        -orig-id: ErrorMessage
        -default: "null"
        type: kafka_string(true)
        doc: The group-level error message, or null if there was no error. Nullable.
      - id: num_tagged_fields
        type: unsigned_varint
      - id: tagged_fields
        type: tagged_field
        repeat: expr
        repeat-expr: num_tagged_fields.value
  describe_share_group_offsets_response_topic:
    params:
      - id: api_version
        type: s2
    seq:
      - id: topic_name
        -orig-id: TopicName
        -entity-type: topicName
        type: kafka_string(true)
        doc: The topic name.
      - id: topic_id
        -orig-id: TopicId
        size: 16
        doc: The unique topic ID. UUID.
      - id: num_partitions
        type: array_length(true)
      - id: partitions
        -orig-id: Partitions
        type: describe_share_group_offsets_response_partition(api_version)
        repeat: expr
        repeat-expr: num_partitions.value
      - id: num_tagged_fields
        type: unsigned_varint
      - id: tagged_fields
        type: tagged_field
        repeat: expr
        repeat-expr: num_tagged_fields.value
  describe_share_group_offsets_response_partition:
    params:
      - id: api_version
        type: s2
    seq:
      - id: partition_index
        -orig-id: PartitionIndex
        type: s4
        doc: The partition index.
      - id: start_offset
        -orig-id: StartOffset
        type: s8
        doc: The share-partition start offset.
      - id: leader_epoch
        -orig-id: LeaderEpoch
        type: s4
        doc: The leader epoch of the partition.
      - id: lag
        -orig-id: Lag
        -default: "-1"
        type: s8
        if: api_version >= 1
        doc: The share-partition lag.
      - id: error_code
        -orig-id: ErrorCode
        type: s2
        doc: The partition-level error code, or 0 if there was no error.
      - id: error_message
        -orig-id: ErrorMessage
        -default: "null"
        type: kafka_string(true)
        doc: The partition-level error message, or null if there was no error. Nullable.
      - id: num_tagged_fields
        type: unsigned_varint
      - id: tagged_fields
        type: tagged_field
        repeat: expr
        repeat-expr: num_tagged_fields.value
