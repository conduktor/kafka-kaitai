# Generated from Apache Kafka 4.4.0, SaslAuthenticateRequest.json. DO NOT EDIT.
meta:
  id: sasl_authenticate_request
  title: Kafka SaslAuthenticateRequest
  license: Apache-2.0
  ks-version: "0.11"
  imports:
    - kafka_bytes
    - tagged_field
    - unsigned_varint
  endian: be
doc: |-
  Valid versions: 0-2.
  Flexible versions: 2+.

  Version 1 is the same as version 0.
  Version 2 adds flexible version support
params:
  - id: api_version
    type: s2
seq:
  - id: auth_bytes
    -orig-id: AuthBytes
    type: kafka_bytes(api_version >= 2)
    doc: The SASL authentication bytes from the client, as defined by the SASL mechanism.
  - id: num_tagged_fields
    type: unsigned_varint
    if: api_version >= 2
  - id: tagged_fields
    type: tagged_field
    repeat: expr
    repeat-expr: num_tagged_fields.value
    if: api_version >= 2
