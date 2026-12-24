# Generated from Apache Kafka 4.4.0, AlterPartitionResponse.json. DO NOT EDIT.
meta:
  id: alter_partition_response
  title: Kafka AlterPartitionResponse
  license: Apache-2.0
  ks-version: "0.11"
  imports:
    - array_length
    - tagged_field
    - unsigned_varint
  endian: be
doc: |-
  Valid versions: 2-3.
  Flexible versions: 0+.

  Versions 0-1 were removed in Apache Kafka 4.0, version 2 is the new baseline.
  Version 1 adds LeaderRecoveryState field (KIP-704).
  Version 2 adds TopicId field to replace TopicName field, can return the following new errors:
  INELIGIBLE_REPLICA, NEW_LEADER_ELECTED and UNKNOWN_TOPIC_ID (KIP-841).

  Version 3 is the same as version 2 (KIP-903).
params:
  - id: api_version
    type: s2
seq:
  - id: throttle_time_ms
    -orig-id: ThrottleTimeMs
    type: s4
    doc: The duration in milliseconds for which the request was throttled due to a quota violation, or zero if the request did not violate any quota.
  - id: error_code
    -orig-id: ErrorCode
    type: s2
    doc: The top level response error code.
  - id: num_topics
    type: array_length(true)
  - id: topics
    -orig-id: Topics
    type: topic_data
    repeat: expr
    repeat-expr: num_topics.value
    doc: The responses for each topic.
  - id: num_tagged_fields
    type: unsigned_varint
  - id: tagged_fields
    type: tagged_field
    repeat: expr
    repeat-expr: num_tagged_fields.value
types:
  topic_data:
    seq:
      - id: topic_id
        -orig-id: TopicId
        size: 16
        doc: The ID of the topic. UUID.
      - id: num_partitions
        type: array_length(true)
      - id: partitions
        -orig-id: Partitions
        type: partition_data
        repeat: expr
        repeat-expr: num_partitions.value
        doc: The responses for each partition.
      - id: num_tagged_fields
        type: unsigned_varint
      - id: tagged_fields
        type: tagged_field
        repeat: expr
        repeat-expr: num_tagged_fields.value
  partition_data:
    seq:
      - id: partition_index
        -orig-id: PartitionIndex
        type: s4
        doc: The partition index.
      - id: error_code
        -orig-id: ErrorCode
        type: s2
        doc: The partition level error code.
      - id: leader_id
        -orig-id: LeaderId
        -entity-type: brokerId
        type: s4
        doc: The broker ID of the leader.
      - id: leader_epoch
        -orig-id: LeaderEpoch
        type: s4
        doc: The leader epoch.
      - id: num_isr
        type: array_length(true)
      - id: isr
        -orig-id: Isr
        -entity-type: brokerId
        type: s4
        repeat: expr
        repeat-expr: num_isr.value
        doc: The in-sync replica IDs.
      - id: leader_recovery_state
        -orig-id: LeaderRecoveryState
        -default: "0"
        type: s1
        doc: 1 if the partition is recovering from an unclean leader election; 0 otherwise.
      - id: partition_epoch
        -orig-id: PartitionEpoch
        type: s4
        doc: The current epoch for the partition for KRaft controllers.
      - id: num_tagged_fields
        type: unsigned_varint
      - id: tagged_fields
        type: tagged_field
        repeat: expr
        repeat-expr: num_tagged_fields.value
