# Generated from Apache Kafka 4.4.0, AddOffsetsToTxnRequest.json. DO NOT EDIT.
meta:
  id: add_offsets_to_txn_request
  title: Kafka AddOffsetsToTxnRequest
  license: Apache-2.0
  ks-version: "0.11"
  imports:
    - kafka_string
    - tagged_field
    - unsigned_varint
  endian: be
doc: |-
  Valid versions: 0-4.
  Flexible versions: 3+.

  Version 1 is the same as version 0.

  Version 2 adds the support for new error code PRODUCER_FENCED.

  Version 3 enables flexible versions.

  Version 4 adds support for new error code TRANSACTION_ABORTABLE (KIP-890).
params:
  - id: api_version
    type: s2
seq:
  - id: transactional_id
    -orig-id: TransactionalId
    -entity-type: transactionalId
    type: kafka_string(api_version >= 3)
    doc: The transactional id corresponding to the transaction.
  - id: producer_id
    -orig-id: ProducerId
    -entity-type: producerId
    type: s8
    doc: Current producer id in use by the transactional id.
  - id: producer_epoch
    -orig-id: ProducerEpoch
    type: s2
    doc: Current epoch associated with the producer id.
  - id: group_id
    -orig-id: GroupId
    -entity-type: groupId
    type: kafka_string(api_version >= 3)
    doc: The unique group identifier.
  - id: num_tagged_fields
    type: unsigned_varint
    if: api_version >= 3
  - id: tagged_fields
    type: tagged_field
    repeat: expr
    repeat-expr: num_tagged_fields.value
    if: api_version >= 3
