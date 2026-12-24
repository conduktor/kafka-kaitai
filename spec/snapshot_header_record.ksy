# Generated from Apache Kafka 4.4.0, SnapshotHeaderRecord.json. DO NOT EDIT.
meta:
  id: snapshot_header_record
  title: Kafka SnapshotHeaderRecord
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
    doc: The version of the snapshot header record.
  - id: last_contained_log_timestamp
    -orig-id: LastContainedLogTimestamp
    type: s8
    doc: The append time of the last record from the log contained in this snapshot.
  - id: num_tagged_fields
    type: unsigned_varint
  - id: tagged_fields
    type: tagged_field
    repeat: expr
    repeat-expr: num_tagged_fields.value
