# Generated from Apache Kafka 4.4.0, TxnOffsetCommitResponse.json. DO NOT EDIT.
meta:
  id: txn_offset_commit_response
  title: Kafka TxnOffsetCommitResponse
  license: Apache-2.0
  ks-version: "0.11"
  imports:
    - array_length
    - kafka_string
    - tagged_field
    - unsigned_varint
  endian: be
doc: |-
  Valid versions: 0-6.
  Flexible versions: 3+.

  Starting in version 1, on quota violation, brokers send out responses before throttling.

  Version 2 is the same as version 1.

  Version 3 adds illegal generation, fenced instance id, and unknown member id errors.

  Version 4 adds support for new error code TRANSACTION_ABORTABLE (KIP-890).

  Version 5 is the same with version 3 (KIP-890).

  Version 6 adds support for topic IDs and removes support for topic names. It can also return
  GROUP_ID_NOT_FOUND, STALE_MEMBER_EPOCH and UNKNOWN_TOPIC_ID (KIP-1319).
params:
  - id: api_version
    type: s2
seq:
  - id: throttle_time_ms
    -orig-id: ThrottleTimeMs
    type: s4
    doc: The duration in milliseconds for which the request was throttled due to a quota violation, or zero if the request did not violate any quota.
  - id: num_topics
    type: array_length(api_version >= 3)
  - id: topics
    -orig-id: Topics
    type: txn_offset_commit_response_topic(api_version)
    repeat: expr
    repeat-expr: num_topics.value
    doc: The responses for each topic.
  - id: num_tagged_fields
    type: unsigned_varint
    if: api_version >= 3
  - id: tagged_fields
    type: tagged_field
    repeat: expr
    repeat-expr: num_tagged_fields.value
    if: api_version >= 3
types:
  txn_offset_commit_response_topic:
    params:
      - id: api_version
        type: s2
    seq:
      - id: name
        -orig-id: Name
        -entity-type: topicName
        type: kafka_string(api_version >= 3)
        if: api_version <= 5
        doc: The topic name.
      - id: topic_id
        -orig-id: TopicId
        size: 16
        if: api_version >= 6
        doc: The topic ID. UUID.
      - id: num_partitions
        type: array_length(api_version >= 3)
      - id: partitions
        -orig-id: Partitions
        type: txn_offset_commit_response_partition(api_version)
        repeat: expr
        repeat-expr: num_partitions.value
        doc: The responses for each partition in the topic.
      - id: num_tagged_fields
        type: unsigned_varint
        if: api_version >= 3
      - id: tagged_fields
        type: tagged_field
        repeat: expr
        repeat-expr: num_tagged_fields.value
        if: api_version >= 3
  txn_offset_commit_response_partition:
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
        if: api_version >= 3
      - id: tagged_fields
        type: tagged_field
        repeat: expr
        repeat-expr: num_tagged_fields.value
        if: api_version >= 3
