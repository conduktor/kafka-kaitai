# Generated from Apache Kafka 4.4.0, ReadShareGroupStateSummaryRequest.json. DO NOT EDIT.
meta:
  id: read_share_group_state_summary_request
  title: Kafka ReadShareGroupStateSummaryRequest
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

  Version 1 introduces DeliveryCompleteCount in the response (KIP-1226).
params:
  - id: api_version
    type: s2
seq:
  - id: group_id
    -orig-id: GroupId
    type: kafka_string(true)
    doc: The group identifier.
  - id: num_topics
    type: array_length(true)
  - id: topics
    -orig-id: Topics
    type: read_state_summary_data
    repeat: expr
    repeat-expr: num_topics.value
    doc: The data for the topics.
  - id: num_tagged_fields
    type: unsigned_varint
  - id: tagged_fields
    type: tagged_field
    repeat: expr
    repeat-expr: num_tagged_fields.value
types:
  read_state_summary_data:
    seq:
      - id: topic_id
        -orig-id: TopicId
        size: 16
        doc: The topic identifier. UUID.
      - id: num_partitions
        type: array_length(true)
      - id: partitions
        -orig-id: Partitions
        type: partition_data
        repeat: expr
        repeat-expr: num_partitions.value
        doc: The data for the partitions.
      - id: num_tagged_fields
        type: unsigned_varint
      - id: tagged_fields
        type: tagged_field
        repeat: expr
        repeat-expr: num_tagged_fields.value
  partition_data:
    seq:
      - id: partition
        -orig-id: Partition
        type: s4
        doc: The partition index.
      - id: leader_epoch
        -orig-id: LeaderEpoch
        type: s4
        doc: The leader epoch of the share-partition.
      - id: num_tagged_fields
        type: unsigned_varint
      - id: tagged_fields
        type: tagged_field
        repeat: expr
        repeat-expr: num_tagged_fields.value
