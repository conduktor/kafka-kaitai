# Generated from Apache Kafka 4.4.0, EnvelopeRequest.json. DO NOT EDIT.
meta:
  id: envelope_request
  title: Kafka EnvelopeRequest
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

  Request struct for forwarding.
params:
  - id: api_version
    type: s2
seq:
  - id: request_data
    -orig-id: RequestData
    type: kafka_bytes(true)
    doc: The embedded request header and data.
  - id: request_principal
    -orig-id: RequestPrincipal
    type: kafka_bytes(true)
    doc: Value of the initial client principal when the request is redirected by a broker. Nullable.
  - id: client_host_address
    -orig-id: ClientHostAddress
    type: kafka_bytes(true)
    doc: The original client's address in bytes.
  - id: num_tagged_fields
    type: unsigned_varint
  - id: tagged_fields
    type: tagged_field
    repeat: expr
    repeat-expr: num_tagged_fields.value
