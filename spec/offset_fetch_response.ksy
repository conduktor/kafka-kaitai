# Generated from Apache Kafka 4.4.0, OffsetFetchResponse.json. DO NOT EDIT.
meta:
  id: offset_fetch_response
  title: Kafka OffsetFetchResponse
  license: Apache-2.0
  ks-version: "0.11"
  imports:
    - array_length
    - kafka_string
    - tagged_field
    - unsigned_varint
  endian: be
doc: |-
  Valid versions: 1-10.
  Flexible versions: 6+.

  Version 0 was removed in Apache Kafka 4.0, Version 1 is the new baseline.

  Version 1 is the same as version 0.

  Version 2 adds a top-level error code.

  Version 3 adds the throttle time.

  Starting in version 4, on quota violation, brokers send out responses before throttling.

  Version 5 adds the leader epoch to the committed offset.

  Version 6 is the first flexible version.

  Version 7 adds pending offset commit as new error response on partition level.

  Version 8 is adding support for fetching offsets for multiple groups

  Version 9 is the first version that can be used with the new consumer group protocol (KIP-848). The response is
  the same as version 8 but can return STALE_MEMBER_EPOCH and UNKNOWN_MEMBER_ID errors when the new consumer group
  protocol is used.

  Version 10 adds support for topic ids and removes support for topic names (KIP-848).
  It can return UNKNOWN_TOPIC_ID if topic IDs used and the topic is not found in metadata.
params:
  - id: api_version
    type: s2
seq:
  - id: throttle_time_ms
    -orig-id: ThrottleTimeMs
    type: s4
    if: api_version >= 3
    doc: The duration in milliseconds for which the request was throttled due to a quota violation, or zero if the request did not violate any quota.
  - id: num_topics
    type: array_length(api_version >= 6)
    if: api_version <= 7
  - id: topics
    -orig-id: Topics
    type: offset_fetch_response_topic(api_version)
    repeat: expr
    repeat-expr: num_topics.value
    if: api_version <= 7
    doc: The responses per topic.
  - id: error_code
    -orig-id: ErrorCode
    -default: "0"
    type: s2
    if: api_version >= 2 and api_version <= 7
    doc: The top-level error code, or 0 if there was no error.
  - id: num_groups
    type: array_length(true)
    if: api_version >= 8
  - id: groups
    -orig-id: Groups
    type: offset_fetch_response_group(api_version)
    repeat: expr
    repeat-expr: num_groups.value
    if: api_version >= 8
    doc: The responses per group id.
  - id: num_tagged_fields
    type: unsigned_varint
    if: api_version >= 6
  - id: tagged_fields
    type: tagged_field
    repeat: expr
    repeat-expr: num_tagged_fields.value
    if: api_version >= 6
types:
  offset_fetch_response_topic:
    params:
      - id: api_version
        type: s2
    seq:
      - id: name
        -orig-id: Name
        -entity-type: topicName
        type: kafka_string(api_version >= 6)
        doc: The topic name.
      - id: num_partitions
        type: array_length(api_version >= 6)
      - id: partitions
        -orig-id: Partitions
        type: offset_fetch_response_partition(api_version)
        repeat: expr
        repeat-expr: num_partitions.value
        doc: The responses per partition.
      - id: num_tagged_fields
        type: unsigned_varint
        if: api_version >= 6
      - id: tagged_fields
        type: tagged_field
        repeat: expr
        repeat-expr: num_tagged_fields.value
        if: api_version >= 6
  offset_fetch_response_partition:
    params:
      - id: api_version
        type: s2
    seq:
      - id: partition_index
        -orig-id: PartitionIndex
        type: s4
        doc: The partition index.
      - id: committed_offset
        -orig-id: CommittedOffset
        type: s8
        doc: The committed message offset.
      - id: committed_leader_epoch
        -orig-id: CommittedLeaderEpoch
        -default: "-1"
        type: s4
        if: api_version >= 5
        doc: The leader epoch.
      - id: metadata
        -orig-id: Metadata
        type: kafka_string(api_version >= 6)
        doc: The partition metadata. Nullable.
      - id: error_code
        -orig-id: ErrorCode
        type: s2
        doc: The error code, or 0 if there was no error.
      - id: num_tagged_fields
        type: unsigned_varint
        if: api_version >= 6
      - id: tagged_fields
        type: tagged_field
        repeat: expr
        repeat-expr: num_tagged_fields.value
        if: api_version >= 6
  offset_fetch_response_group:
    params:
      - id: api_version
        type: s2
    seq:
      - id: group_id
        -orig-id: GroupId
        -entity-type: groupId
        type: kafka_string(true)
        doc: The group ID.
      - id: num_topics
        type: array_length(true)
      - id: topics
        -orig-id: Topics
        type: offset_fetch_response_topics(api_version)
        repeat: expr
        repeat-expr: num_topics.value
        doc: The responses per topic.
      - id: error_code
        -orig-id: ErrorCode
        -default: "0"
        type: s2
        doc: The group-level error code, or 0 if there was no error.
      - id: num_tagged_fields
        type: unsigned_varint
      - id: tagged_fields
        type: tagged_field
        repeat: expr
        repeat-expr: num_tagged_fields.value
  offset_fetch_response_topics:
    params:
      - id: api_version
        type: s2
    seq:
      - id: name
        -orig-id: Name
        -entity-type: topicName
        type: kafka_string(true)
        if: api_version <= 9
        doc: The topic name.
      - id: topic_id
        -orig-id: TopicId
        size: 16
        if: api_version >= 10
        doc: The topic ID. UUID.
      - id: num_partitions
        type: array_length(true)
      - id: partitions
        -orig-id: Partitions
        type: offset_fetch_response_partitions
        repeat: expr
        repeat-expr: num_partitions.value
        doc: The responses per partition.
      - id: num_tagged_fields
        type: unsigned_varint
      - id: tagged_fields
        type: tagged_field
        repeat: expr
        repeat-expr: num_tagged_fields.value
  offset_fetch_response_partitions:
    seq:
      - id: partition_index
        -orig-id: PartitionIndex
        type: s4
        doc: The partition index.
      - id: committed_offset
        -orig-id: CommittedOffset
        type: s8
        doc: The committed message offset.
      - id: committed_leader_epoch
        -orig-id: CommittedLeaderEpoch
        -default: "-1"
        type: s4
        doc: The leader epoch.
      - id: metadata
        -orig-id: Metadata
        type: kafka_string(true)
        doc: The partition metadata. Nullable.
      - id: error_code
        -orig-id: ErrorCode
        type: s2
        doc: The partition-level error code, or 0 if there was no error.
      - id: num_tagged_fields
        type: unsigned_varint
      - id: tagged_fields
        type: tagged_field
        repeat: expr
        repeat-expr: num_tagged_fields.value
