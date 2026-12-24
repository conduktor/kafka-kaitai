# Generated from Apache Kafka 4.4.0, DescribeGroupsRequest.json. DO NOT EDIT.
meta:
  id: describe_groups_request
  title: Kafka DescribeGroupsRequest
  license: Apache-2.0
  ks-version: "0.11"
  imports:
    - array_length
    - kafka_string
    - tagged_field
    - unsigned_varint
  endian: be
doc: |-
  Valid versions: 0-6.
  Flexible versions: 5+.

  Versions 1 and 2 are the same as version 0.

  Starting in version 3, authorized operations can be requested.

  Starting in version 4, the response will include group.instance.id info for members.

  Version 5 is the first flexible version.

  Version 6 returns error code GROUP_ID_NOT_FOUND if the group ID is not found (KIP-1043).
params:
  - id: api_version
    type: s2
seq:
  - id: num_groups
    type: array_length(api_version >= 5)
  - id: groups
    -orig-id: Groups
    -entity-type: groupId
    type: kafka_string(api_version >= 5)
    repeat: expr
    repeat-expr: num_groups.value
    doc: The names of the groups to describe.
  - id: include_authorized_operations
    -orig-id: IncludeAuthorizedOperations
    type: u1
    if: api_version >= 3
    doc: Whether to include authorized operations. Boolean.
  - id: num_tagged_fields
    type: unsigned_varint
    if: api_version >= 5
  - id: tagged_fields
    type: tagged_field
    repeat: expr
    repeat-expr: num_tagged_fields.value
    if: api_version >= 5
