# Generated from Apache Kafka 4.4.0, OffsetCommitRequest.json. DO NOT EDIT.
meta:
  id: offset_commit_request
  title: Kafka OffsetCommitRequest
  license: Apache-2.0
  ks-version: "0.11"
  imports:
    - array_length
    - kafka_string
    - tagged_field
    - unsigned_varint
  endian: be
doc: |-
  Valid versions: 2-10.
  Flexible versions: 8+.

  Versions 0-1 were removed in Apache Kafka 4.0, Version 2 is the new baseline.

  Version 1 adds timestamp and group membership information, as well as the commit timestamp.

  Version 2 adds retention time.  It removes the commit timestamp added in version 1.

  Version 3 and 4 are the same as version 2.

  Version 5 removes the retention time, which is now controlled only by a broker configuration.

  Version 6 adds the leader epoch for fencing.

  version 7 adds a new field called groupInstanceId to indicate member identity across restarts.

  Version 8 is the first flexible version.

  Version 9 is the first version that can be used with the new consumer group protocol (KIP-848). The
  request is the same as version 8.

  Version 10 adds support for topic ids and removes support for topic names (KIP-848).
params:
  - id: api_version
    type: s2
seq:
  - id: group_id
    -orig-id: GroupId
    -entity-type: groupId
    type: kafka_string(api_version >= 8)
    doc: The unique group identifier.
  - id: generation_id_or_member_epoch
    -orig-id: GenerationIdOrMemberEpoch
    -default: "-1"
    type: s4
    doc: The generation of the group if using the classic group protocol or the member epoch if using the consumer protocol.
  - id: member_id
    -orig-id: MemberId
    type: kafka_string(api_version >= 8)
    doc: The member ID assigned by the group coordinator.
  - id: group_instance_id
    -orig-id: GroupInstanceId
    -default: "null"
    type: kafka_string(api_version >= 8)
    if: api_version >= 7
    doc: The unique identifier of the consumer instance provided by end user. Nullable.
  - id: retention_time_ms
    -orig-id: RetentionTimeMs
    -default: "-1"
    type: s8
    if: api_version <= 4
    doc: The time period in ms to retain the offset.
  - id: num_topics
    type: array_length(api_version >= 8)
  - id: topics
    -orig-id: Topics
    type: offset_commit_request_topic(api_version)
    repeat: expr
    repeat-expr: num_topics.value
    doc: The topics to commit offsets for.
  - id: num_tagged_fields
    type: unsigned_varint
    if: api_version >= 8
  - id: tagged_fields
    type: tagged_field
    repeat: expr
    repeat-expr: num_tagged_fields.value
    if: api_version >= 8
types:
  offset_commit_request_topic:
    params:
      - id: api_version
        type: s2
    seq:
      - id: name
        -orig-id: Name
        -entity-type: topicName
        type: kafka_string(api_version >= 8)
        if: api_version <= 9
        doc: The topic name.
      - id: topic_id
        -orig-id: TopicId
        size: 16
        if: api_version >= 10
        doc: The topic ID. UUID.
      - id: num_partitions
        type: array_length(api_version >= 8)
      - id: partitions
        -orig-id: Partitions
        type: offset_commit_request_partition(api_version)
        repeat: expr
        repeat-expr: num_partitions.value
        doc: Each partition to commit offsets for.
      - id: num_tagged_fields
        type: unsigned_varint
        if: api_version >= 8
      - id: tagged_fields
        type: tagged_field
        repeat: expr
        repeat-expr: num_tagged_fields.value
        if: api_version >= 8
  offset_commit_request_partition:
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
        doc: The message offset to be committed.
      - id: committed_leader_epoch
        -orig-id: CommittedLeaderEpoch
        -default: "-1"
        type: s4
        if: api_version >= 6
        doc: The leader epoch of this partition.
      - id: committed_metadata
        -orig-id: CommittedMetadata
        type: kafka_string(api_version >= 8)
        doc: Any associated metadata the client wants to keep. Nullable.
      - id: num_tagged_fields
        type: unsigned_varint
        if: api_version >= 8
      - id: tagged_fields
        type: tagged_field
        repeat: expr
        repeat-expr: num_tagged_fields.value
        if: api_version >= 8
