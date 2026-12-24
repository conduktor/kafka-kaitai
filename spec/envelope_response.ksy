# Generated from Apache Kafka 4.4.0, EnvelopeResponse.json. DO NOT EDIT.
meta:
  id: envelope_response
  title: Kafka EnvelopeResponse
  license: Apache-2.0
  ks-version: "0.11"
  imports:
    - kafka_bytes
    - tagged_field
    - unsigned_varint
  endian: be
doc: |-
  Valid versions: 0.
  Flexible versions: 0+.

  Response struct for forwarding.
params:
  - id: api_version
    type: s2
seq:
  - id: response_data
    -orig-id: ResponseData
    -default: "null"
    type: kafka_bytes(true)
    doc: The embedded response header and data. Nullable.
  - id: error_code
    -orig-id: ErrorCode
    type: s2
    doc: The error code, or 0 if there was no error.
  - id: num_tagged_fields
    type: unsigned_varint
  - id: tagged_fields
    type: tagged_field
    repeat: expr
    repeat-expr: num_tagged_fields.value
