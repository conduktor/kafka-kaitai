# Generated from Apache Kafka 4.4.0, BrokerHeartbeatResponse.json. DO NOT EDIT.
meta:
  id: broker_heartbeat_response
  title: Kafka BrokerHeartbeatResponse
  license: Apache-2.0
  ks-version: "0.11"
  imports:
    - tagged_field
    - unsigned_varint
  endian: be
doc: |-
  Valid versions: 0-2.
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
  - id: is_caught_up
    -orig-id: IsCaughtUp
    -default: "false"
    type: u1
    doc: True if the broker has approximately caught up with the latest metadata. Boolean.
  - id: is_fenced
    -orig-id: IsFenced
    -default: "true"
    type: u1
    doc: True if the broker is fenced. Boolean.
  - id: should_shut_down
    -orig-id: ShouldShutDown
    type: u1
    doc: True if the broker should proceed with its shutdown. Boolean.
  - id: num_tagged_fields
    type: unsigned_varint
  - id: tagged_fields
    type: tagged_field
    repeat: expr
    repeat-expr: num_tagged_fields.value
