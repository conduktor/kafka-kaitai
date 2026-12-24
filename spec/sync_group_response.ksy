# Generated from Apache Kafka 4.4.0, SyncGroupResponse.json. DO NOT EDIT.
meta:
  id: sync_group_response
  title: Kafka SyncGroupResponse
  license: Apache-2.0
  ks-version: "0.11"
  imports:
    - kafka_bytes
    - kafka_string
    - tagged_field
    - unsigned_varint
  endian: be
doc: |-
  Valid versions: 0-5.
  Flexible versions: 4+.

  Version 1 adds throttle time.

  Starting in version 2, on quota violation, brokers send out responses before throttling.

  Starting from version 3, syncGroupRequest supports a new field called groupInstanceId to indicate member identity across restarts.

  Version 4 is the first flexible version.

  Starting from version 5, the broker sends back the Protocol Type and the Protocol Name
  to the client (KIP-559).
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
  - id: protocol_type
    -orig-id: ProtocolType
    -default: "null"
    type: kafka_string(true)
    if: api_version >= 5
    doc: The group protocol type. Nullable.
  - id: protocol_name
    -orig-id: ProtocolName
    -default: "null"
    type: kafka_string(true)
    if: api_version >= 5
    doc: The group protocol name. Nullable.
  - id: assignment
    -orig-id: Assignment
    type: kafka_bytes(api_version >= 4)
    doc: The member assignment.
  - id: num_tagged_fields
    type: unsigned_varint
    if: api_version >= 4
  - id: tagged_fields
    type: tagged_field
    repeat: expr
    repeat-expr: num_tagged_fields.value
    if: api_version >= 4
