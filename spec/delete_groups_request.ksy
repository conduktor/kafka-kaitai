# Generated from Apache Kafka 4.4.0, DeleteGroupsRequest.json. DO NOT EDIT.
meta:
  id: delete_groups_request
  title: Kafka DeleteGroupsRequest
  license: Apache-2.0
  ks-version: "0.11"
  imports:
    - array_length
    - kafka_string
    - tagged_field
    - unsigned_varint
  endian: be
doc: |-
  Valid versions: 0-3.
  Flexible versions: 2+.

  Version 1 is the same as version 0.

  Version 2 is the first flexible version.

  Version 3 corresponds to the addition of an ErrorMessage field on each per-group
  result in the response (populated when the broker needs to surface a cause to the
  caller). The request body shape is unchanged at version 3.
params:
  - id: api_version
    type: s2
seq:
  - id: num_groups_names
    type: array_length(api_version >= 2)
  - id: groups_names
    -orig-id: GroupsNames
    -entity-type: groupId
    type: kafka_string(api_version >= 2)
    repeat: expr
    repeat-expr: num_groups_names.value
    doc: The group names to delete.
  - id: num_tagged_fields
    type: unsigned_varint
    if: api_version >= 2
  - id: tagged_fields
    type: tagged_field
    repeat: expr
    repeat-expr: num_tagged_fields.value
    if: api_version >= 2
