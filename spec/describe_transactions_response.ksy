# Generated from Apache Kafka 4.4.0, DescribeTransactionsResponse.json. DO NOT EDIT.
meta:
  id: describe_transactions_response
  title: Kafka DescribeTransactionsResponse
  license: Apache-2.0
  ks-version: "0.11"
  imports:
    - array_length
    - kafka_string
    - tagged_field
    - unsigned_varint
  endian: be
doc: |-
  Valid versions: 0.
  Flexible versions: 0+.
params:
  - id: api_version
    type: s2
seq:
  - id: throttle_time_ms
    -orig-id: ThrottleTimeMs
    type: s4
    doc: The duration in milliseconds for which the request was throttled due to a quota violation, or zero if the request did not violate any quota.
  - id: num_transaction_states
    type: array_length(true)
  - id: transaction_states
    -orig-id: TransactionStates
    type: transaction_state_struct
    repeat: expr
    repeat-expr: num_transaction_states.value
    doc: The current state of the transaction.
  - id: num_tagged_fields
    type: unsigned_varint
  - id: tagged_fields
    type: tagged_field
    repeat: expr
    repeat-expr: num_tagged_fields.value
types:
  transaction_state_struct:
    seq:
      - id: error_code
        -orig-id: ErrorCode
        type: s2
        doc: The error code.
      - id: transactional_id
        -orig-id: TransactionalId
        -entity-type: transactionalId
        type: kafka_string(true)
        doc: The transactional id.
      - id: transaction_state
        -orig-id: TransactionState
        type: kafka_string(true)
        doc: The current transaction state of the producer.
      - id: transaction_timeout_ms
        -orig-id: TransactionTimeoutMs
        type: s4
        doc: The timeout in milliseconds for the transaction.
      - id: transaction_start_time_ms
        -orig-id: TransactionStartTimeMs
        type: s8
        doc: The start time of the transaction in milliseconds.
      - id: producer_id
        -orig-id: ProducerId
        -entity-type: producerId
        type: s8
        doc: The current producer id associated with the transaction.
      - id: producer_epoch
        -orig-id: ProducerEpoch
        type: s2
        doc: The current epoch associated with the producer id.
      - id: num_topics
        type: array_length(true)
      - id: topics
        -orig-id: Topics
        type: topic_data
        repeat: expr
        repeat-expr: num_topics.value
        doc: The set of partitions included in the current transaction (if active). When a transaction is preparing to commit or abort, this will include only partitions which do not have markers.
      - id: num_tagged_fields
        type: unsigned_varint
      - id: tagged_fields
        type: tagged_field
        repeat: expr
        repeat-expr: num_tagged_fields.value
  topic_data:
    seq:
      - id: topic
        -orig-id: Topic
        -entity-type: topicName
        type: kafka_string(true)
        doc: The topic name.
      - id: num_partitions
        type: array_length(true)
      - id: partitions
        -orig-id: Partitions
        type: s4
        repeat: expr
        repeat-expr: num_partitions.value
        doc: The partition ids included in the current transaction.
      - id: num_tagged_fields
        type: unsigned_varint
      - id: tagged_fields
        type: tagged_field
        repeat: expr
        repeat-expr: num_tagged_fields.value
