# Generated from Apache Kafka 4.4.0, ListTransactionsResponse.json. DO NOT EDIT.
meta:
  id: list_transactions_response
  title: Kafka ListTransactionsResponse
  license: Apache-2.0
  ks-version: "0.11"
  imports:
    - array_length
    - kafka_string
    - tagged_field
    - unsigned_varint
  endian: be
doc: |-
  Valid versions: 0-2.
  Flexible versions: 0+.

  Version 1 is the same as version 0 (KIP-994).
  This API can return InvalidRegularExpression (KIP-1152).
params:
  - id: api_version
    type: s2
seq:
  - id: throttle_time_ms
    -orig-id: ThrottleTimeMs
    type: s4
    doc: The duration in milliseconds for which the request was throttled due to a quota violation, or zero if the request did not violate any quota.
  - id: error_code
    -orig-id: ErrorCode
    type: s2
    doc: The error code, or 0 if there was no error.
  - id: num_unknown_state_filters
    type: array_length(true)
  - id: unknown_state_filters
    -orig-id: UnknownStateFilters
    type: kafka_string(true)
    repeat: expr
    repeat-expr: num_unknown_state_filters.value
    doc: Set of state filters provided in the request which were unknown to the transaction coordinator.
  - id: num_transaction_states
    type: array_length(true)
  - id: transaction_states
    -orig-id: TransactionStates
    type: transaction_state_struct
    repeat: expr
    repeat-expr: num_transaction_states.value
    doc: The current state of the transaction for the transactional id.
  - id: num_tagged_fields
    type: unsigned_varint
  - id: tagged_fields
    type: tagged_field
    repeat: expr
    repeat-expr: num_tagged_fields.value
types:
  transaction_state_struct:
    seq:
      - id: transactional_id
        -orig-id: TransactionalId
        -entity-type: transactionalId
        type: kafka_string(true)
        doc: The transactional id.
      - id: producer_id
        -orig-id: ProducerId
        -entity-type: producerId
        type: s8
        doc: The producer id.
      - id: transaction_state
        -orig-id: TransactionState
        type: kafka_string(true)
        doc: The current transaction state of the producer.
      - id: num_tagged_fields
        type: unsigned_varint
      - id: tagged_fields
        type: tagged_field
        repeat: expr
        repeat-expr: num_tagged_fields.value
