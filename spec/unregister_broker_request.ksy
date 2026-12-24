# Generated from Apache Kafka 4.4.0, UnregisterBrokerRequest.json. DO NOT EDIT.
meta:
  id: unregister_broker_request
  title: Kafka UnregisterBrokerRequest
  license: Apache-2.0
  ks-version: "0.11"
  imports:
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
  - id: broker_id
    -orig-id: BrokerId
    -entity-type: brokerId
    type: s4
    doc: The broker ID to unregister.
  - id: num_tagged_fields
    type: unsigned_varint
  - id: tagged_fields
    type: tagged_field
    repeat: expr
    repeat-expr: num_tagged_fields.value
