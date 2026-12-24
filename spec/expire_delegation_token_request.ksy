# Generated from Apache Kafka 4.4.0, ExpireDelegationTokenRequest.json. DO NOT EDIT.
meta:
  id: expire_delegation_token_request
  title: Kafka ExpireDelegationTokenRequest
  license: Apache-2.0
  ks-version: "0.11"
  imports:
    - kafka_bytes
    - tagged_field
    - unsigned_varint
  endian: be
doc: |-
  Valid versions: 1-2.
  Flexible versions: 2+.

  Version 0 was removed in Apache Kafka 4.0, Version 1 is the new baseline.
  Version 1 is the same as version 0.
  Version 2 adds flexible version support
params:
  - id: api_version
    type: s2
seq:
  - id: hmac
    -orig-id: Hmac
    type: kafka_bytes(api_version >= 2)
    doc: The HMAC of the delegation token to be expired.
  - id: expiry_time_period_ms
    -orig-id: ExpiryTimePeriodMs
    type: s8
    doc: The expiry time period in milliseconds.
  - id: num_tagged_fields
    type: unsigned_varint
    if: api_version >= 2
  - id: tagged_fields
    type: tagged_field
    repeat: expr
    repeat-expr: num_tagged_fields.value
    if: api_version >= 2
