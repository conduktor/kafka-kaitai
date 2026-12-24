# Generated from Apache Kafka 4.4.0, ResponseHeader.json. DO NOT EDIT.
meta:
  id: response_header
  title: Kafka ResponseHeader
  license: Apache-2.0
  ks-version: "0.11"
  imports:
    - tagged_field
    - unsigned_varint
  endian: be
doc: |-
  Valid versions: 0-1.
  Flexible versions: 1+.

  Version 1 is the first flexible version.
params:
  - id: api_version
    type: s2
seq:
  - id: correlation_id
    -orig-id: CorrelationId
    type: s4
    doc: The correlation ID of this response.
  - id: num_tagged_fields
    type: unsigned_varint
    if: api_version >= 1
  - id: tagged_fields
    type: tagged_field
    repeat: expr
    repeat-expr: num_tagged_fields.value
    if: api_version >= 1
