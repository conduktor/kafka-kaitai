# Generated from Apache Kafka 4.4.0, OffsetForLeaderEpochResponse.json. DO NOT EDIT.
meta:
  id: offset_for_leader_epoch_response
  title: Kafka OffsetForLeaderEpochResponse
  license: Apache-2.0
  ks-version: "0.11"
  imports:
    - array_length
    - kafka_string
    - tagged_field
    - unsigned_varint
  endian: be
doc: |-
  Valid versions: 2-4.
  Flexible versions: 4+.

  Versions 0-1 were removed in Apache Kafka 4.0, Version 2 is the new baseline.

  Version 1 added the leader epoch to the response.

  Version 2 added the throttle time.

  Version 3 is the same as version 2.

  Version 4 enables flexible versions.
params:
  - id: api_version
    type: s2
seq:
  - id: throttle_time_ms
    -orig-id: ThrottleTimeMs
    type: s4
    doc: The duration in milliseconds for which the request was throttled due to a quota violation, or zero if the request did not violate any quota.
  - id: num_topics
    type: array_length(api_version >= 4)
  - id: topics
    -orig-id: Topics
    type: offset_for_leader_topic_result(api_version)
    repeat: expr
    repeat-expr: num_topics.value
    doc: Each topic we fetched offsets for.
  - id: num_tagged_fields
    type: unsigned_varint
    if: api_version >= 4
  - id: tagged_fields
    type: tagged_field
    repeat: expr
    repeat-expr: num_tagged_fields.value
    if: api_version >= 4
types:
  offset_for_leader_topic_result:
    params:
      - id: api_version
        type: s2
    seq:
      - id: topic
        -orig-id: Topic
        -entity-type: topicName
        type: kafka_string(api_version >= 4)
        doc: The topic name.
      - id: num_partitions
        type: array_length(api_version >= 4)
      - id: partitions
        -orig-id: Partitions
        type: epoch_end_offset(api_version)
        repeat: expr
        repeat-expr: num_partitions.value
        doc: Each partition in the topic we fetched offsets for.
      - id: num_tagged_fields
        type: unsigned_varint
        if: api_version >= 4
      - id: tagged_fields
        type: tagged_field
        repeat: expr
        repeat-expr: num_tagged_fields.value
        if: api_version >= 4
  epoch_end_offset:
    params:
      - id: api_version
        type: s2
    seq:
      - id: error_code
        -orig-id: ErrorCode
        type: s2
        doc: The error code 0, or if there was no error.
      - id: partition
        -orig-id: Partition
        type: s4
        doc: The partition index.
      - id: leader_epoch
        -orig-id: LeaderEpoch
        -default: "-1"
        type: s4
        doc: The leader epoch of the partition.
      - id: end_offset
        -orig-id: EndOffset
        -default: "-1"
        type: s8
        doc: The end offset of the epoch.
      - id: num_tagged_fields
        type: unsigned_varint
        if: api_version >= 4
      - id: tagged_fields
        type: tagged_field
        repeat: expr
        repeat-expr: num_tagged_fields.value
        if: api_version >= 4
