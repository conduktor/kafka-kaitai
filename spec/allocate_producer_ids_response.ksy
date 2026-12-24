# Generated from Apache Kafka 4.4.0, AllocateProducerIdsResponse.json. DO NOT EDIT.
meta:
  id: allocate_producer_ids_response
  title: Kafka AllocateProducerIdsResponse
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
  - id: throttle_time_ms
    -orig-id: ThrottleTimeMs
    type: s4
    doc: The duration in milliseconds for which the request was throttled due to a quota violation, or zero if the request did not violate any quota.
  - id: error_code
    -orig-id: ErrorCode
    type: s2
    doc: The top level response error code.
  - id: producer_id_start
    -orig-id: ProducerIdStart
    -entity-type: producerId
    type: s8
    doc: The first producer ID in this range, inclusive.
  - id: producer_id_len
    -orig-id: ProducerIdLen
    type: s4
    doc: The number of producer IDs in this range.
  - id: num_tagged_fields
    type: unsigned_varint
  - id: tagged_fields
    type: tagged_field
    repeat: expr
    repeat-expr: num_tagged_fields.value
