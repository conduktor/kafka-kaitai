# Generated from Apache Kafka 4.4.0, TxnOffsetCommitRequest.json. DO NOT EDIT.
meta:
  id: txn_offset_commit_request
  title: Kafka TxnOffsetCommitRequest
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

  Version 1 is the same as version 0.

  Version 2 adds the committed leader epoch.

  Version 3 adds the member.id, group.instance.id and generation.id.

  Version 4 adds support for new error code TRANSACTION_ABORTABLE (KIP-890).

  Version 5 is the same as version 4 (KIP-890). Note when TxnOffsetCommit requests are used in transaction, if
  transaction V2 (KIP_890 part 2) is enabled, the TxnOffsetCommit request will also include the function for a
  AddOffsetsToTxn call. If V2 is disabled, the client can't use TxnOffsetCommit request version higher than 4 within
  a transaction.

  Version 6 adds support for topic IDs and removes support for topic names (KIP-1319).
params:
  - id: api_version
    type: s2
seq:
  - id: transactional_id
    -orig-id: TransactionalId
    -entity-type: transactionalId
    type: kafka_string(api_version >= 3)
    doc: The ID of the transaction.
  - id: group_id
    -orig-id: GroupId
    -entity-type: groupId
    type: kafka_string(api_version >= 3)
    doc: The ID of the group.
  - id: producer_id
    -orig-id: ProducerId
    -entity-type: producerId
    type: s8
    doc: The current producer ID in use by the transactional ID.
  - id: producer_epoch
    -orig-id: ProducerEpoch
    type: s2
    doc: The current epoch associated with the producer ID.
  - id: generation_id_or_member_epoch
    -orig-id: GenerationIdOrMemberEpoch
    -default: "-1"
    type: s4
    if: api_version >= 3
    doc: The generation of the group if using the classic group protocol or the member epoch if using the consumer protocol.
  - id: member_id
    -orig-id: MemberId
    type: kafka_string(true)
    if: api_version >= 3
    doc: The member ID assigned by the group coordinator.
  - id: group_instance_id
    -orig-id: GroupInstanceId
    -default: "null"
    type: kafka_string(true)
    if: api_version >= 3
    doc: The unique identifier of the consumer instance provided by end user. Nullable.
  - id: num_topics
    type: array_length(api_version >= 3)
  - id: topics
    -orig-id: Topics
    type: txn_offset_commit_request_topic(api_version)
    repeat: expr
    repeat-expr: num_topics.value
    doc: Each topic that we want to commit offsets for.
  - id: num_tagged_fields
    type: unsigned_varint
    if: api_version >= 3
  - id: tagged_fields
    type: tagged_field
    repeat: expr
    repeat-expr: num_tagged_fields.value
    if: api_version >= 3
types:
  txn_offset_commit_request_topic:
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
        type: txn_offset_commit_request_partition(api_version)
        repeat: expr
        repeat-expr: num_partitions.value
        doc: The partitions inside the topic that we want to commit offsets for.
      - id: num_tagged_fields
        type: unsigned_varint
        if: api_version >= 3
      - id: tagged_fields
        type: tagged_field
        repeat: expr
        repeat-expr: num_tagged_fields.value
        if: api_version >= 3
  txn_offset_commit_request_partition:
    params:
      - id: api_version
        type: s2
    seq:
      - id: partition_index
        -orig-id: PartitionIndex
        type: s4
        doc: The index of the partition within the topic.
      - id: committed_offset
        -orig-id: CommittedOffset
        type: s8
        doc: The message offset to be committed.
      - id: committed_leader_epoch
        -orig-id: CommittedLeaderEpoch
        -default: "-1"
        type: s4
        if: api_version >= 2
        doc: The leader epoch of the last consumed record.
      - id: committed_metadata
        -orig-id: CommittedMetadata
        type: kafka_string(api_version >= 3)
        doc: Any associated metadata the client wants to keep. Nullable.
      - id: num_tagged_fields
        type: unsigned_varint
        if: api_version >= 3
      - id: tagged_fields
        type: tagged_field
        repeat: expr
        repeat-expr: num_tagged_fields.value
        if: api_version >= 3
