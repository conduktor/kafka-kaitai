# Generated from Apache Kafka 4.4.0, AddPartitionsToTxnResponse.json. DO NOT EDIT.
meta:
  id: add_partitions_to_txn_response
  title: Kafka AddPartitionsToTxnResponse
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

  Starting in version 1, on quota violation brokers send out responses before throttling.

  Version 2 adds the support for new error code PRODUCER_FENCED.

  Version 3 enables flexible versions.

  Version 4 adds support to batch multiple transactions and a top level error code.

  Version 5 adds support for new error code TRANSACTION_ABORTABLE (KIP-890).
params:
  - id: api_version
    type: s2
seq:
  - id: throttle_time_ms
    -orig-id: ThrottleTimeMs
    type: s4
    doc: Duration in milliseconds for which the request was throttled due to a quota violation, or zero if the request did not violate any quota.
  - id: error_code
    -orig-id: ErrorCode
    type: s2
    if: api_version >= 4
    doc: The response top level error code.
  - id: num_results_by_transaction
    type: array_length(true)
    if: api_version >= 4
  - id: results_by_transaction
    -orig-id: ResultsByTransaction
    type: add_partitions_to_txn_result(api_version)
    repeat: expr
    repeat-expr: num_results_by_transaction.value
    if: api_version >= 4
    doc: Results categorized by transactional ID.
  - id: num_results_by_topic_v3_and_below
    type: array_length(api_version >= 3)
    if: api_version <= 3
  - id: results_by_topic_v3_and_below
    -orig-id: ResultsByTopicV3AndBelow
    type: add_partitions_to_txn_topic_result(api_version)
    repeat: expr
    repeat-expr: num_results_by_topic_v3_and_below.value
    if: api_version <= 3
    doc: The results for each topic.
  - id: num_tagged_fields
    type: unsigned_varint
    if: api_version >= 3
  - id: tagged_fields
    type: tagged_field
    repeat: expr
    repeat-expr: num_tagged_fields.value
    if: api_version >= 3
types:
  add_partitions_to_txn_result:
    params:
      - id: api_version
        type: s2
    seq:
      - id: transactional_id
        -orig-id: TransactionalId
        -entity-type: transactionalId
        type: kafka_string(true)
        doc: The transactional id corresponding to the transaction.
      - id: num_topic_results
        type: array_length(true)
      - id: topic_results
        -orig-id: TopicResults
        type: add_partitions_to_txn_topic_result(api_version)
        repeat: expr
        repeat-expr: num_topic_results.value
        doc: The results for each topic.
      - id: num_tagged_fields
        type: unsigned_varint
      - id: tagged_fields
        type: tagged_field
        repeat: expr
        repeat-expr: num_tagged_fields.value
  add_partitions_to_txn_topic_result:
    params:
      - id: api_version
        type: s2
    seq:
      - id: name
        -orig-id: Name
        -entity-type: topicName
        type: kafka_string(api_version >= 3)
        doc: The topic name.
      - id: num_results_by_partition
        type: array_length(api_version >= 3)
      - id: results_by_partition
        -orig-id: ResultsByPartition
        type: add_partitions_to_txn_partition_result(api_version)
        repeat: expr
        repeat-expr: num_results_by_partition.value
        doc: The results for each partition.
      - id: num_tagged_fields
        type: unsigned_varint
        if: api_version >= 3
      - id: tagged_fields
        type: tagged_field
        repeat: expr
        repeat-expr: num_tagged_fields.value
        if: api_version >= 3
  add_partitions_to_txn_partition_result:
    params:
      - id: api_version
        type: s2
    seq:
      - id: partition_index
        -orig-id: PartitionIndex
        type: s4
        doc: The partition indexes.
      - id: partition_error_code
        -orig-id: PartitionErrorCode
        type: s2
        doc: The response error code.
      - id: num_tagged_fields
        type: unsigned_varint
        if: api_version >= 3
      - id: tagged_fields
        type: tagged_field
        repeat: expr
        repeat-expr: num_tagged_fields.value
        if: api_version >= 3
