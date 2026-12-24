# Generated from Apache Kafka 4.4.0, ListTransactionsRequest.json. DO NOT EDIT.
meta:
  id: list_transactions_request
  title: Kafka ListTransactionsRequest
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

  Version 1: adds DurationFilter to list transactions older than specified duration
  Version 2: adds TransactionalIdPattern to list transactions with the same pattern(KIP-1152)
params:
  - id: api_version
    type: s2
seq:
  - id: num_state_filters
    type: array_length(true)
  - id: state_filters
    -orig-id: StateFilters
    type: kafka_string(true)
    repeat: expr
    repeat-expr: num_state_filters.value
    doc: 'The transaction states to filter by: if empty, all transactions are returned; if non-empty, then only transactions matching one of the filtered states will be returned.'
  - id: num_producer_id_filters
    type: array_length(true)
  - id: producer_id_filters
    -orig-id: ProducerIdFilters
    -entity-type: producerId
    type: s8
    repeat: expr
    repeat-expr: num_producer_id_filters.value
    doc: 'The producerIds to filter by: if empty, all transactions will be returned; if non-empty, only transactions which match one of the filtered producerIds will be returned.'
  - id: duration_filter
    -orig-id: DurationFilter
    -default: "-1"
    type: s8
    if: api_version >= 1
    doc: 'Duration (in millis) to filter by: if < 0, all transactions will be returned; otherwise, only transactions running longer than this duration will be returned.'
  - id: transactional_id_pattern
    -orig-id: TransactionalIdPattern
    -default: "null"
    type: kafka_string(true)
    if: api_version >= 2
    doc: 'The transactional ID regular expression pattern to filter by: if it is empty or null, all transactions are returned; Otherwise then only the transactions matching the given regular expression will be returned. Nullable.'
  - id: num_tagged_fields
    type: unsigned_varint
  - id: tagged_fields
    type: tagged_field
    repeat: expr
    repeat-expr: num_tagged_fields.value
