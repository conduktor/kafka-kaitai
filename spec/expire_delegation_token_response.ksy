# Generated from Apache Kafka 4.4.0, ExpireDelegationTokenResponse.json. DO NOT EDIT.
meta:
  id: expire_delegation_token_response
  title: Kafka ExpireDelegationTokenResponse
  license: Apache-2.0
  ks-version: "0.11"
  imports:
    - tagged_field
    - unsigned_varint
  endian: be
doc: |-
  Valid versions: 1-2.
  Flexible versions: 2+.

  Version 0 was removed in Apache Kafka 4.0, Version 1 is the new baseline.
  Starting in version 1, on quota violation, brokers send out responses before throttling.
  Version 2 adds flexible version support
params:
  - id: api_version
    type: s2
seq:
  - id: error_code
    -orig-id: ErrorCode
    type: s2
    doc: The error code, or 0 if there was no error.
  - id: expiry_timestamp_ms
    -orig-id: ExpiryTimestampMs
    type: s8
    doc: The timestamp in milliseconds at which this token expires.
  - id: throttle_time_ms
    -orig-id: ThrottleTimeMs
    type: s4
    doc: The duration in milliseconds for which the request was throttled due to a quota violation, or zero if the request did not violate any quota.
  - id: num_tagged_fields
    type: unsigned_varint
    if: api_version >= 2
  - id: tagged_fields
    type: tagged_field
    repeat: expr
    repeat-expr: num_tagged_fields.value
    if: api_version >= 2
