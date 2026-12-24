# Generated from Apache Kafka 4.4.0, BrokerRegistrationResponse.json. DO NOT EDIT.
meta:
  id: broker_registration_response
  title: Kafka BrokerRegistrationResponse
  license: Apache-2.0
  ks-version: "0.11"
  imports:
    - tagged_field
    - unsigned_varint
  endian: be
doc: |-
  Valid versions: 0-4.
  Flexible versions: 0+.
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
    doc: The error code, or 0 if there was no error.
  - id: broker_epoch
    -orig-id: BrokerEpoch
    -default: "-1"
    type: s8
    doc: The broker's assigned epoch, or -1 if none was assigned.
  - id: num_tagged_fields
    type: unsigned_varint
  - id: tagged_fields
    type: tagged_field
    repeat: expr
    repeat-expr: num_tagged_fields.value
