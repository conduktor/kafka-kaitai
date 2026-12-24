# Generated from Apache Kafka 4.4.0, ShareGroupDescribeRequest.json. DO NOT EDIT.
meta:
  id: share_group_describe_request
  title: Kafka ShareGroupDescribeRequest
  license: Apache-2.0
  ks-version: "0.11"
  imports:
    - array_length
    - kafka_string
    - tagged_field
    - unsigned_varint
  endian: be
doc: |-
  Valid versions: 1.
  Flexible versions: 0+.

  Version 0 was used for early access of KIP-932 in Apache Kafka 4.0 but removed in Apache Kafka 4.1.

  Version 1 is the initial stable version (KIP-932).
params:
  - id: api_version
    type: s2
seq:
  - id: num_group_ids
    type: array_length(true)
  - id: group_ids
    -orig-id: GroupIds
    -entity-type: groupId
    type: kafka_string(true)
    repeat: expr
    repeat-expr: num_group_ids.value
    doc: The ids of the groups to describe.
  - id: include_authorized_operations
    -orig-id: IncludeAuthorizedOperations
    type: u1
    doc: Whether to include authorized operations. Boolean.
  - id: num_tagged_fields
    type: unsigned_varint
  - id: tagged_fields
    type: tagged_field
    repeat: expr
    repeat-expr: num_tagged_fields.value
