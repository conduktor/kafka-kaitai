# Generated from Apache Kafka 4.4.0, DescribeTransactionsRequest.json. DO NOT EDIT.
meta:
  id: describe_transactions_request
  title: Kafka DescribeTransactionsRequest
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
  - id: num_transactional_ids
    type: array_length(true)
  - id: transactional_ids
    -orig-id: TransactionalIds
    -entity-type: transactionalId
    type: kafka_string(true)
    repeat: expr
    repeat-expr: num_transactional_ids.value
    doc: Array of transactionalIds to include in describe results. If empty, then no results will be returned.
  - id: num_tagged_fields
    type: unsigned_varint
  - id: tagged_fields
    type: tagged_field
    repeat: expr
    repeat-expr: num_tagged_fields.value
