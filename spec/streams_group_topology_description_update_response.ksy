# Generated from Apache Kafka 4.4.0, StreamsGroupTopologyDescriptionUpdateResponse.json. DO NOT EDIT.
meta:
  id: streams_group_topology_description_update_response
  title: Kafka StreamsGroupTopologyDescriptionUpdateResponse
  license: Apache-2.0
  ks-version: "0.11"
  imports:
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
  - id: throttle_time_ms
    -orig-id: ThrottleTimeMs
    type: s4
    doc: The duration in milliseconds for which the request was throttled due to a quota violation, or zero if the request did not violate any quota.
  - id: error_code
    -orig-id: ErrorCode
    type: s2
    doc: The top-level error code, or 0 if there was no error.
  - id: error_message
    -orig-id: ErrorMessage
    -default: "null"
    type: kafka_string(true)
    doc: The top-level error message, or null if there was no error. Nullable.
  - id: num_tagged_fields
    type: unsigned_varint
  - id: tagged_fields
    type: tagged_field
    repeat: expr
    repeat-expr: num_tagged_fields.value
