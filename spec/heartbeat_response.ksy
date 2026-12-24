# Generated from Apache Kafka 4.4.0, HeartbeatResponse.json. DO NOT EDIT.
meta:
  id: heartbeat_response
  title: Kafka HeartbeatResponse
  license: Apache-2.0
  ks-version: "0.11"
  imports:
    - tagged_field
    - unsigned_varint
  endian: be
doc: |-
  Valid versions: 0-4.
  Flexible versions: 4+.

  Version 1 adds throttle time.

  Starting in version 2, on quota violation, brokers send out responses before throttling.

  Starting from version 3, heartbeatRequest supports a new field called groupInstanceId to indicate member identity across restarts.

  Version 4 is the first flexible version.
params:
  - id: api_version
    type: s2
seq:
  - id: throttle_time_ms
    -orig-id: ThrottleTimeMs
    type: s4
    if: api_version >= 1
    doc: The duration in milliseconds for which the request was throttled due to a quota violation, or zero if the request did not violate any quota.
  - id: error_code
    -orig-id: ErrorCode
    type: s2
    doc: The error code, or 0 if there was no error.
  - id: num_tagged_fields
    type: unsigned_varint
    if: api_version >= 4
  - id: tagged_fields
    type: tagged_field
    repeat: expr
    repeat-expr: num_tagged_fields.value
    if: api_version >= 4
