# Generated from Apache Kafka 4.4.0, AllocateProducerIdsRequest.json. DO NOT EDIT.
meta:
  id: allocate_producer_ids_request
  title: Kafka AllocateProducerIdsRequest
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
    doc: The ID of the requesting broker.
  - id: broker_epoch
    -orig-id: BrokerEpoch
    -default: "-1"
    type: s8
    doc: The epoch of the requesting broker.
  - id: num_tagged_fields
    type: unsigned_varint
  - id: tagged_fields
    type: tagged_field
    repeat: expr
    repeat-expr: num_tagged_fields.value
