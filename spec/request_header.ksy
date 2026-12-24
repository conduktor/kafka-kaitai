# Generated from Apache Kafka 4.4.0, RequestHeader.json. DO NOT EDIT.
meta:
  id: request_header
  title: Kafka RequestHeader
  license: Apache-2.0
  ks-version: "0.11"
  imports:
    - kafka_string
    - tagged_field
    - unsigned_varint
  endian: be
doc: |-
  Valid versions: 1-2.
  Flexible versions: 2+.

  Version 0 was removed in Apache Kafka 4.0, Version 1 is the new baseline.

  Version 0 of the RequestHeader is only used by v0 of ControlledShutdownRequest.

  Version 1 is the first version with ClientId.

  Version 2 is the first flexible version.
params:
  - id: api_version
    type: s2
seq:
  - id: request_api_key
    -orig-id: RequestApiKey
    type: s2
    doc: The API key of this request.
  - id: request_api_version
    -orig-id: RequestApiVersion
    type: s2
    doc: The API version of this request.
  - id: correlation_id
    -orig-id: CorrelationId
    type: s4
    doc: The correlation ID of this request.
  - id: client_id
    -orig-id: ClientId
    type: kafka_string(false)
    doc: The client ID string. Nullable.
  - id: num_tagged_fields
    type: unsigned_varint
    if: api_version >= 2
  - id: tagged_fields
    type: tagged_field
    repeat: expr
    repeat-expr: num_tagged_fields.value
    if: api_version >= 2
