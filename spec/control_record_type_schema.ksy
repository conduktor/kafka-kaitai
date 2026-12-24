# Generated from Apache Kafka 4.4.0, ControlRecordTypeSchema.json. DO NOT EDIT.
meta:
  id: control_record_type_schema
  title: Kafka ControlRecordTypeSchema
  license: Apache-2.0
  ks-version: "0.11"
  endian: be
doc: |-
  Valid versions: 0.
  Flexible versions: none.
params:
  - id: api_version
    type: s2
seq:
  - id: type_
    -orig-id: Type
    type: s2
    doc: The type of the control record, such as commit or abort
