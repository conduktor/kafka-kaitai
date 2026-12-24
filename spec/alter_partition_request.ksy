# Generated from Apache Kafka 4.4.0, AlterPartitionRequest.json. DO NOT EDIT.
meta:
  id: alter_partition_request
  title: Kafka AlterPartitionRequest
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
  Version 2 adds TopicId field to replace TopicName field (KIP-841).

  Version 3 adds the NewIsrEpochs field and deprecates the NewIsr field (KIP-903).
params:
  - id: api_version
    type: s2
seq:
  - id: broker_id
    -orig-id: BrokerId
    -entity-type: brokerId
    type: s4
    doc: The ID of the requesting broker.
  - id: broker_epoch
    -orig-id: BrokerEpoch
    -default: "-1"
    type: s8
    doc: The epoch of the requesting broker.
  - id: num_topics
    type: array_length(true)
  - id: topics
    -orig-id: Topics
    type: topic_data(api_version)
    repeat: expr
    repeat-expr: num_topics.value
    doc: The topics to alter ISRs for.
  - id: num_tagged_fields
    type: unsigned_varint
  - id: tagged_fields
    type: tagged_field
    repeat: expr
    repeat-expr: num_tagged_fields.value
types:
  topic_data:
    params:
      - id: api_version
        type: s2
    seq:
      - id: topic_id
        -orig-id: TopicId
        size: 16
        doc: The ID of the topic to alter ISRs for. UUID.
      - id: num_partitions
        type: array_length(true)
      - id: partitions
        -orig-id: Partitions
        type: partition_data(api_version)
        repeat: expr
        repeat-expr: num_partitions.value
        doc: The partitions to alter ISRs for.
      - id: num_tagged_fields
        type: unsigned_varint
      - id: tagged_fields
        type: tagged_field
        repeat: expr
        repeat-expr: num_tagged_fields.value
  partition_data:
    params:
      - id: api_version
        type: s2
    seq:
      - id: partition_index
        -orig-id: PartitionIndex
        type: s4
        doc: The partition index.
      - id: leader_epoch
        -orig-id: LeaderEpoch
        type: s4
        doc: The leader epoch of this partition.
      - id: num_new_isr
        type: array_length(true)
        if: api_version <= 2
      - id: new_isr
        -orig-id: NewIsr
        -entity-type: brokerId
        type: s4
        repeat: expr
        repeat-expr: num_new_isr.value
        if: api_version <= 2
        doc: The ISR for this partition. Deprecated since version 3.
      - id: num_new_isr_with_epochs
        type: array_length(true)
        if: api_version >= 3
      - id: new_isr_with_epochs
        -orig-id: NewIsrWithEpochs
        type: broker_state
        repeat: expr
        repeat-expr: num_new_isr_with_epochs.value
        if: api_version >= 3
        doc: The ISR for this partition.
      - id: leader_recovery_state
        -orig-id: LeaderRecoveryState
        -default: "0"
        type: s1
        doc: 1 if the partition is recovering from an unclean leader election; 0 otherwise.
      - id: partition_epoch
        -orig-id: PartitionEpoch
        type: s4
        doc: The expected epoch of the partition which is being updated.
      - id: num_tagged_fields
        type: unsigned_varint
      - id: tagged_fields
        type: tagged_field
        repeat: expr
        repeat-expr: num_tagged_fields.value
  broker_state:
    seq:
      - id: broker_id
        -orig-id: BrokerId
        -entity-type: brokerId
        type: s4
        doc: The ID of the broker.
      - id: broker_epoch
        -orig-id: BrokerEpoch
        -default: "-1"
        type: s8
        doc: The epoch of the broker. It will be -1 if the epoch check is not supported.
      - id: num_tagged_fields
        type: unsigned_varint
      - id: tagged_fields
        type: tagged_field
        repeat: expr
        repeat-expr: num_tagged_fields.value
