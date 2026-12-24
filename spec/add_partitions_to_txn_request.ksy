# Generated from Apache Kafka 4.4.0, AddPartitionsToTxnRequest.json. DO NOT EDIT.
meta:
  id: add_partitions_to_txn_request
  title: Kafka AddPartitionsToTxnRequest
  license: Apache-2.0
  ks-version: "0.11"
  imports:
    - array_length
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

  Version 4 adds VerifyOnly field to check if partitions are already in transaction and adds support to batch multiple transactions.

  Version 5 adds support for new error code TRANSACTION_ABORTABLE (KIP-890).
  Versions 3 and below will be exclusively used by clients and versions 4 and above will be used by brokers.
params:
  - id: api_version
    type: s2
seq:
  - id: num_transactions
    type: array_length(true)
    if: api_version >= 4
  - id: transactions
    -orig-id: Transactions
    type: add_partitions_to_txn_transaction(api_version)
    repeat: expr
    repeat-expr: num_transactions.value
    if: api_version >= 4
    doc: List of transactions to add partitions to.
  - id: v3_and_below_transactional_id
    -orig-id: V3AndBelowTransactionalId
    -entity-type: transactionalId
    type: kafka_string(api_version >= 3)
    if: api_version <= 3
    doc: The transactional id corresponding to the transaction.
  - id: v3_and_below_producer_id
    -orig-id: V3AndBelowProducerId
    -entity-type: producerId
    type: s8
    if: api_version <= 3
    doc: Current producer id in use by the transactional id.
  - id: v3_and_below_producer_epoch
    -orig-id: V3AndBelowProducerEpoch
    type: s2
    if: api_version <= 3
    doc: Current epoch associated with the producer id.
  - id: num_v3_and_below_topics
    type: array_length(api_version >= 3)
    if: api_version <= 3
  - id: v3_and_below_topics
    -orig-id: V3AndBelowTopics
    type: add_partitions_to_txn_topic(api_version)
    repeat: expr
    repeat-expr: num_v3_and_below_topics.value
    if: api_version <= 3
    doc: The partitions to add to the transaction.
  - id: num_tagged_fields
    type: unsigned_varint
    if: api_version >= 3
  - id: tagged_fields
    type: tagged_field
    repeat: expr
    repeat-expr: num_tagged_fields.value
    if: api_version >= 3
types:
  add_partitions_to_txn_transaction:
    params:
      - id: api_version
        type: s2
    seq:
      - id: transactional_id
        -orig-id: TransactionalId
        -entity-type: transactionalId
        type: kafka_string(true)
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
      - id: verify_only
        -orig-id: VerifyOnly
        -default: "false"
        type: u1
        doc: Boolean to signify if we want to check if the partition is in the transaction rather than add it. Boolean.
      - id: num_topics
        type: array_length(true)
      - id: topics
        -orig-id: Topics
        type: add_partitions_to_txn_topic(api_version)
        repeat: expr
        repeat-expr: num_topics.value
        doc: The partitions to add to the transaction.
      - id: num_tagged_fields
        type: unsigned_varint
      - id: tagged_fields
        type: tagged_field
        repeat: expr
        repeat-expr: num_tagged_fields.value
  add_partitions_to_txn_topic:
    params:
      - id: api_version
        type: s2
    seq:
      - id: name
        -orig-id: Name
        -entity-type: topicName
        type: kafka_string(api_version >= 3)
        doc: The name of the topic.
      - id: num_partitions
        type: array_length(api_version >= 3)
      - id: partitions
        -orig-id: Partitions
        type: s4
        repeat: expr
        repeat-expr: num_partitions.value
        doc: The partition indexes to add to the transaction.
      - id: num_tagged_fields
        type: unsigned_varint
        if: api_version >= 3
      - id: tagged_fields
        type: tagged_field
        repeat: expr
        repeat-expr: num_tagged_fields.value
        if: api_version >= 3
