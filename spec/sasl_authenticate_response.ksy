# Generated from Apache Kafka 4.4.0, SaslAuthenticateResponse.json. DO NOT EDIT.
meta:
  id: sasl_authenticate_response
  title: Kafka SaslAuthenticateResponse
  license: Apache-2.0
  ks-version: "0.11"
  imports:
    - kafka_bytes
    - kafka_string
    - tagged_field
    - unsigned_varint
  endian: be
doc: |-
  Valid versions: 0-2.
  Flexible versions: 2+.

  Version 1 adds the session lifetime.
  Version 2 adds flexible version support
params:
  - id: api_version
    type: s2
seq:
  - id: error_code
    -orig-id: ErrorCode
    type: s2
    doc: The error code, or 0 if there was no error.
  - id: error_message
    -orig-id: ErrorMessage
    type: kafka_string(api_version >= 2)
    doc: The error message, or null if there was no error. Nullable.
  - id: auth_bytes
    -orig-id: AuthBytes
    type: kafka_bytes(api_version >= 2)
    doc: The SASL authentication bytes from the server, as defined by the SASL mechanism.
  - id: session_lifetime_ms
    -orig-id: SessionLifetimeMs
    -default: "0"
    type: s8
    if: api_version >= 1
    doc: Number of milliseconds after which only re-authentication over the existing connection to create a new session can occur.
  - id: num_tagged_fields
    type: unsigned_varint
    if: api_version >= 2
  - id: tagged_fields
    type: tagged_field
    repeat: expr
    repeat-expr: num_tagged_fields.value
    if: api_version >= 2
