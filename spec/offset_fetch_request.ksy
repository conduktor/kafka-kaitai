# Generated from Apache Kafka 4.4.0, OffsetFetchRequest.json. DO NOT EDIT.
meta:
  id: offset_fetch_request
  title: Kafka OffsetFetchRequest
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

  In version 0, the request read offsets from ZK.

  Starting in version 1, the broker supports fetching offsets from the internal __consumer_offsets topic.

  Starting in version 2, the request can contain a null topics array to indicate that offsets
  for all topics should be fetched. It also returns a top level error code
  for group or coordinator level errors.

  Version 3, 4, and 5 are the same as version 2.

  Version 6 is the first flexible version.

  Version 7 is adding the require stable flag.

  Version 8 is adding support for fetching offsets for multiple groups at a time.

  Version 9 is the first version that can be used with the new consumer group protocol (KIP-848). It adds
  the MemberId and MemberEpoch fields. Those are filled in and validated when the new consumer protocol is used.

  Version 10 adds support for topic ids and removes support for topic names (KIP-848).
params:
  - id: api_version
    type: s2
seq:
  - id: group_id
    -orig-id: GroupId
    -entity-type: groupId
    type: kafka_string(api_version >= 6)
    if: api_version <= 7
    doc: The group to fetch offsets for.
  - id: num_topics
    type: array_length(api_version >= 6)
    if: api_version <= 7
  - id: topics
    -orig-id: Topics
    type: offset_fetch_request_topic(api_version)
    repeat: expr
    repeat-expr: num_topics.value
    if: 'api_version <= 7 ? num_topics.value >= 0 : false'
    doc: Each topic we would like to fetch offsets for, or null to fetch offsets for all topics. Nullable in versions 2-7.
  - id: num_groups
    type: array_length(true)
    if: api_version >= 8
  - id: groups
    -orig-id: Groups
    type: offset_fetch_request_group(api_version)
    repeat: expr
    repeat-expr: num_groups.value
    if: api_version >= 8
    doc: Each group we would like to fetch offsets for.
  - id: require_stable
    -orig-id: RequireStable
    -default: "false"
    type: u1
    if: api_version >= 7
    doc: Whether broker should hold on returning unstable offsets but set a retriable error code for the partitions. Boolean.
  - id: num_tagged_fields
    type: unsigned_varint
    if: api_version >= 6
  - id: tagged_fields
    type: tagged_field
    repeat: expr
    repeat-expr: num_tagged_fields.value
    if: api_version >= 6
types:
  offset_fetch_request_topic:
    params:
      - id: api_version
        type: s2
    seq:
      - id: name
        -orig-id: Name
        -entity-type: topicName
        type: kafka_string(api_version >= 6)
        doc: The topic name.
      - id: num_partition_indexes
        type: array_length(api_version >= 6)
      - id: partition_indexes
        -orig-id: PartitionIndexes
        type: s4
        repeat: expr
        repeat-expr: num_partition_indexes.value
        doc: The partition indexes we would like to fetch offsets for.
      - id: num_tagged_fields
        type: unsigned_varint
        if: api_version >= 6
      - id: tagged_fields
        type: tagged_field
        repeat: expr
        repeat-expr: num_tagged_fields.value
        if: api_version >= 6
  offset_fetch_request_group:
    params:
      - id: api_version
        type: s2
    seq:
      - id: group_id
        -orig-id: GroupId
        -entity-type: groupId
        type: kafka_string(true)
        doc: The group ID.
      - id: member_id
        -orig-id: MemberId
        -default: "null"
        type: kafka_string(true)
        if: api_version >= 9
        doc: The member id. Nullable.
      - id: member_epoch
        -orig-id: MemberEpoch
        -default: "-1"
        type: s4
        if: api_version >= 9
        doc: The member epoch if using the new consumer protocol (KIP-848).
      - id: num_topics
        type: array_length(true)
      - id: topics
        -orig-id: Topics
        type: offset_fetch_request_topics(api_version)
        repeat: expr
        repeat-expr: num_topics.value
        if: num_topics.value >= 0
        doc: Each topic we would like to fetch offsets for, or null to fetch offsets for all topics. Nullable.
      - id: num_tagged_fields
        type: unsigned_varint
      - id: tagged_fields
        type: tagged_field
        repeat: expr
        repeat-expr: num_tagged_fields.value
  offset_fetch_request_topics:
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
      - id: num_partition_indexes
        type: array_length(true)
      - id: partition_indexes
        -orig-id: PartitionIndexes
        type: s4
        repeat: expr
        repeat-expr: num_partition_indexes.value
        doc: The partition indexes we would like to fetch offsets for.
      - id: num_tagged_fields
        type: unsigned_varint
      - id: tagged_fields
        type: tagged_field
        repeat: expr
        repeat-expr: num_tagged_fields.value
