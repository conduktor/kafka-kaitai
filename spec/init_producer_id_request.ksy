# Generated from Apache Kafka 4.4.0, InitProducerIdRequest.json. DO NOT EDIT.
meta:
  id: init_producer_id_request
  title: Kafka InitProducerIdRequest
  license: Apache-2.0
  ks-version: "0.11"
  imports:
    - kafka_string
    - tagged_field
    - unsigned_varint
  endian: be
doc: |-
  Valid versions: 0-6.
  Flexible versions: 2+.
  The latest version is unstable.

  Version 1 is the same as version 0.

  Version 2 is the first flexible version.

  Version 3 adds ProducerId and ProducerEpoch, allowing producers to try to resume after an INVALID_PRODUCER_EPOCH error

  Version 4 adds the support for new error code PRODUCER_FENCED.

  Version 5 adds support for new error code TRANSACTION_ABORTABLE (KIP-890).

  Version 6 adds support for 2PC (KIP-939).
params:
  - id: api_version
    type: s2
seq:
  - id: transactional_id
    -orig-id: TransactionalId
    -entity-type: transactionalId
    type: kafka_string(api_version >= 2)
    doc: The transactional id, or null if the producer is not transactional. Nullable.
  - id: transaction_timeout_ms
    -orig-id: TransactionTimeoutMs
    type: s4
    doc: The time in ms to wait before aborting idle transactions sent by this producer. This is only relevant if a TransactionalId has been defined.
  - id: producer_id
    -orig-id: ProducerId
    -default: "-1"
    -entity-type: producerId
    type: s8
    if: api_version >= 3
    doc: The producer id. This is used to disambiguate requests if a transactional id is reused following its expiration.
  - id: producer_epoch
    -orig-id: ProducerEpoch
    -default: "-1"
    type: s2
    if: api_version >= 3
    doc: The producer's current epoch. This will be checked against the producer epoch on the broker, and the request will return an error if they do not match.
  - id: enable2_pc
    -orig-id: Enable2Pc
    -default: "false"
    type: u1
    if: api_version >= 6
    doc: True if the client wants to enable two-phase commit (2PC) protocol for transactions. Boolean.
  - id: keep_prepared_txn
    -orig-id: KeepPreparedTxn
    -default: "false"
    type: u1
    if: api_version >= 6
    doc: True if the client wants to keep the currently ongoing transaction instead of aborting it. Boolean.
  - id: num_tagged_fields
    type: unsigned_varint
    if: api_version >= 2
  - id: tagged_fields
    type: tagged_field
    repeat: expr
    repeat-expr: num_tagged_fields.value
    if: api_version >= 2
