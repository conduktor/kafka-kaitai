# Generated from Apache Kafka 4.4.0, KRaftVersionRecord.json. DO NOT EDIT.
meta:
  id: kraft_version_record
  title: Kafka KRaftVersionRecord
  license: Apache-2.0
  ks-version: "0.11"
  imports:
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
  - id: version
    -orig-id: Version
    type: s2
    doc: The version of the kraft version record.
  - id: kraft_version
    -orig-id: KRaftVersion
    type: s2
    doc: The kraft protocol version.
  - id: num_tagged_fields
    type: unsigned_varint
  - id: tagged_fields
    type: tagged_field
    repeat: expr
    repeat-expr: num_tagged_fields.value
