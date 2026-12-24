# Generated from Apache Kafka 4.4.0, FindCoordinatorResponse.json. DO NOT EDIT.
meta:
  id: find_coordinator_response
  title: Kafka FindCoordinatorResponse
  license: Apache-2.0
  ks-version: "0.11"
  imports:
    - array_length
    - kafka_string
    - tagged_field
    - unsigned_varint
  endian: be
doc: |-
  Valid versions: 0-6.
  Flexible versions: 3+.

  Version 1 adds throttle time and error messages.

  Starting in version 2, on quota violation, brokers send out responses before throttling.

  Version 3 is the first flexible version.

  Version 4 adds support for batching via Coordinators (KIP-699)

  Version 5 adds support for new error code TRANSACTION_ABORTABLE (KIP-890).

  Version 6 adds support for share groups (KIP-932).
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
    if: api_version <= 3
    doc: The error code, or 0 if there was no error.
  - id: error_message
    -orig-id: ErrorMessage
    type: kafka_string(api_version >= 3)
    if: api_version >= 1 and api_version <= 3
    doc: The error message, or null if there was no error. Nullable.
  - id: node_id
    -orig-id: NodeId
    -entity-type: brokerId
    type: s4
    if: api_version <= 3
    doc: The node id.
  - id: host
    -orig-id: Host
    type: kafka_string(api_version >= 3)
    if: api_version <= 3
    doc: The host name.
  - id: port
    -orig-id: Port
    type: s4
    if: api_version <= 3
    doc: The port.
  - id: num_coordinators
    type: array_length(true)
    if: api_version >= 4
  - id: coordinators
    -orig-id: Coordinators
    type: coordinator
    repeat: expr
    repeat-expr: num_coordinators.value
    if: api_version >= 4
    doc: Each coordinator result in the response.
  - id: num_tagged_fields
    type: unsigned_varint
    if: api_version >= 3
  - id: tagged_fields
    type: tagged_field
    repeat: expr
    repeat-expr: num_tagged_fields.value
    if: api_version >= 3
types:
  coordinator:
    seq:
      - id: key
        -orig-id: Key
        type: kafka_string(true)
        doc: The coordinator key.
      - id: node_id
        -orig-id: NodeId
        -entity-type: brokerId
        type: s4
        doc: The node id.
      - id: host
        -orig-id: Host
        type: kafka_string(true)
        doc: The host name.
      - id: port
        -orig-id: Port
        type: s4
        doc: The port.
      - id: error_code
        -orig-id: ErrorCode
        type: s2
        doc: The error code, or 0 if there was no error.
      - id: error_message
        -orig-id: ErrorMessage
        type: kafka_string(true)
        doc: The error message, or null if there was no error. Nullable.
      - id: num_tagged_fields
        type: unsigned_varint
      - id: tagged_fields
        type: tagged_field
        repeat: expr
        repeat-expr: num_tagged_fields.value
