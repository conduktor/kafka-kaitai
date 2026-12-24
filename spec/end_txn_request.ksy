# Generated from Apache Kafka 4.4.0, EndTxnRequest.json. DO NOT EDIT.
meta:
  id: end_txn_request
  title: Kafka EndTxnRequest
  license: Apache-2.0
  ks-version: "0.11"
  imports:
    - kafka_string
    - tagged_field
    - unsigned_varint
  endian: be
doc: |-
  Valid versions: 0-5.
  Flexible versions: 3+.

  Version 1 is the same as version 0.

  Version 2 adds the support for new error code PRODUCER_FENCED.

  Version 3 enables flexible versions.

  Version 4 adds support for new error code TRANSACTION_ABORTABLE (KIP-890).

  Version 5 enables bumping epoch on every transaction (KIP-890 Part 2)
params:
  - id: api_version
    type: s2
seq:
  - id: transactional_id
    -orig-id: TransactionalId
    -entity-type: transactionalId
    type: kafka_string(api_version >= 3)
    doc: The ID of the transaction to end.
  - id: producer_id
    -orig-id: ProducerId
    -entity-type: producerId
    type: s8
    doc: The producer ID.
  - id: producer_epoch
    -orig-id: ProducerEpoch
    type: s2
    doc: The current epoch associated with the producer.
  - id: committed
    -orig-id: Committed
    type: u1
    doc: True if the transaction was committed, false if it was aborted. Boolean.
  - id: num_tagged_fields
    type: unsigned_varint
    if: api_version >= 3
  - id: tagged_fields
    type: tagged_field
    repeat: expr
    repeat-expr: num_tagged_fields.value
    if: api_version >= 3
