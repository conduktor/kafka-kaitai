# Generated from Apache Kafka 4.4.0, ListGroupsRequest.json. DO NOT EDIT.
meta:
  id: list_groups_request
  title: Kafka ListGroupsRequest
  license: Apache-2.0
  ks-version: "0.11"
  imports:
    - array_length
    - kafka_string
    - tagged_field
    - unsigned_varint
  endian: be
doc: |-
  Valid versions: 0-5.
  Flexible versions: 3+.

  Version 1 and 2 are the same as version 0.

  Version 3 is the first flexible version.

  Version 4 adds the StatesFilter field (KIP-518).

  Version 5 adds the TypesFilter field (KIP-848).
params:
  - id: api_version
    type: s2
seq:
  - id: num_states_filter
    type: array_length(true)
    if: api_version >= 4
  - id: states_filter
    -orig-id: StatesFilter
    type: kafka_string(true)
    repeat: expr
    repeat-expr: num_states_filter.value
    if: api_version >= 4
    doc: The states of the groups we want to list. If empty, all groups are returned with their state.
  - id: num_types_filter
    type: array_length(true)
    if: api_version >= 5
  - id: types_filter
    -orig-id: TypesFilter
    type: kafka_string(true)
    repeat: expr
    repeat-expr: num_types_filter.value
    if: api_version >= 5
    doc: The types of the groups we want to list. If empty, all groups are returned with their type.
  - id: num_tagged_fields
    type: unsigned_varint
    if: api_version >= 3
  - id: tagged_fields
    type: tagged_field
    repeat: expr
    repeat-expr: num_tagged_fields.value
    if: api_version >= 3
