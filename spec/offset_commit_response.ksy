# Generated from Apache Kafka 4.4.0, OffsetCommitResponse.json. DO NOT EDIT.
meta:
  id: offset_commit_response
  title: Kafka OffsetCommitResponse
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

  Versions 1 and 2 are the same as version 0.

  Version 3 adds the throttle time to the response.

  Starting in version 4, on quota violation, brokers send out responses before throttling.

  Versions 5 and 6 are the same as version 4.

  Version 7 offsetCommitRequest supports a new field called groupInstanceId to indicate member identity across restarts.

  Version 8 is the first flexible version.

  Version 9 is the first version that can be used with the new consumer group protocol (KIP-848). The response is
  the same as version 8 but can return STALE_MEMBER_EPOCH when the new consumer group protocol is used and
  GROUP_ID_NOT_FOUND when the group does not exist for both protocols.

  Version 10 adds support for topic ids and removes support for topic names (KIP-848).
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
    type: array_length(api_version >= 8)
  - id: topics
    -orig-id: Topics
    type: offset_commit_response_topic(api_version)
    repeat: expr
    repeat-expr: num_topics.value
    doc: The responses for each topic.
  - id: num_tagged_fields
    type: unsigned_varint
    if: api_version >= 8
  - id: tagged_fields
    type: tagged_field
    repeat: expr
    repeat-expr: num_tagged_fields.value
    if: api_version >= 8
types:
  offset_commit_response_topic:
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
        type: offset_commit_response_partition(api_version)
        repeat: expr
        repeat-expr: num_partitions.value
        doc: The responses for each partition in the topic.
      - id: num_tagged_fields
        type: unsigned_varint
        if: api_version >= 8
      - id: tagged_fields
        type: tagged_field
        repeat: expr
        repeat-expr: num_tagged_fields.value
        if: api_version >= 8
  offset_commit_response_partition:
    params:
      - id: api_version
        type: s2
    seq:
      - id: partition_index
        -orig-id: PartitionIndex
        type: s4
        doc: The partition index.
      - id: error_code
        -orig-id: ErrorCode
        type: s2
        doc: The error code, or 0 if there was no error.
      - id: num_tagged_fields
        type: unsigned_varint
        if: api_version >= 8
      - id: tagged_fields
        type: tagged_field
        repeat: expr
        repeat-expr: num_tagged_fields.value
        if: api_version >= 8
