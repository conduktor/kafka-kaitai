# Generated from Apache Kafka 4.4.0, ShareAcknowledgeRequest.json. DO NOT EDIT.
meta:
  id: share_acknowledge_request
  title: Kafka ShareAcknowledgeRequest
  license: Apache-2.0
  ks-version: "0.11"
  imports:
    - array_length
    - kafka_string
    - tagged_field
    - unsigned_varint
  endian: be
doc: |-
  Valid versions: 1-2.
  Flexible versions: 0+.

  Version 0 was used for early access of KIP-932 in Apache Kafka 4.0 but removed in Apache Kafka 4.1.

  Version 1 is the initial stable version (KIP-932).

  Version 2 introduces Renew acknowledgements (KIP-1222).
params:
  - id: api_version
    type: s2
seq:
  - id: group_id
    -orig-id: GroupId
    -default: "null"
    -entity-type: groupId
    type: kafka_string(true)
    doc: The group identifier. Nullable.
  - id: member_id
    -orig-id: MemberId
    type: kafka_string(true)
    doc: The member ID. Nullable.
  - id: share_session_epoch
    -orig-id: ShareSessionEpoch
    type: s4
    doc: 'The current share session epoch: 0 to open a share session; -1 to close it; otherwise increments for consecutive requests.'
  - id: is_renew_ack
    -orig-id: IsRenewAck
    -default: "false"
    type: u1
    if: api_version >= 2
    doc: Whether Renew type acknowledgements present in AcknowledgementBatches. Boolean.
  - id: num_topics
    type: array_length(true)
  - id: topics
    -orig-id: Topics
    type: acknowledge_topic
    repeat: expr
    repeat-expr: num_topics.value
    doc: The topics containing records to acknowledge.
  - id: num_tagged_fields
    type: unsigned_varint
  - id: tagged_fields
    type: tagged_field
    repeat: expr
    repeat-expr: num_tagged_fields.value
types:
  acknowledge_topic:
    seq:
      - id: topic_id
        -orig-id: TopicId
        size: 16
        doc: The unique topic ID. UUID.
      - id: num_partitions
        type: array_length(true)
      - id: partitions
        -orig-id: Partitions
        type: acknowledge_partition
        repeat: expr
        repeat-expr: num_partitions.value
        doc: The partitions containing records to acknowledge.
      - id: num_tagged_fields
        type: unsigned_varint
      - id: tagged_fields
        type: tagged_field
        repeat: expr
        repeat-expr: num_tagged_fields.value
  acknowledge_partition:
    seq:
      - id: partition_index
        -orig-id: PartitionIndex
        type: s4
        doc: The partition index.
      - id: num_acknowledgement_batches
        type: array_length(true)
      - id: acknowledgement_batches
        -orig-id: AcknowledgementBatches
        type: acknowledgement_batch
        repeat: expr
        repeat-expr: num_acknowledgement_batches.value
        doc: Record batches to acknowledge.
      - id: num_tagged_fields
        type: unsigned_varint
      - id: tagged_fields
        type: tagged_field
        repeat: expr
        repeat-expr: num_tagged_fields.value
  acknowledgement_batch:
    seq:
      - id: first_offset
        -orig-id: FirstOffset
        type: s8
        doc: First offset of batch of records to acknowledge.
      - id: last_offset
        -orig-id: LastOffset
        type: s8
        doc: Last offset (inclusive) of batch of records to acknowledge.
      - id: num_acknowledge_types
        type: array_length(true)
      - id: acknowledge_types
        -orig-id: AcknowledgeTypes
        type: s1
        repeat: expr
        repeat-expr: num_acknowledge_types.value
        doc: Array of acknowledge types - 0:Gap,1:Accept,2:Release,3:Reject,4:Renew.
      - id: num_tagged_fields
        type: unsigned_varint
      - id: tagged_fields
        type: tagged_field
        repeat: expr
        repeat-expr: num_tagged_fields.value
