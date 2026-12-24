# Generated from Apache Kafka 4.4.0, ConsumerGroupDescribeRequest.json. DO NOT EDIT.
meta:
  id: consumer_group_describe_request
  title: Kafka ConsumerGroupDescribeRequest
  license: Apache-2.0
  ks-version: "0.11"
  imports:
    - array_length
    - kafka_string
    - tagged_field
    - unsigned_varint
  endian: be
doc: |-
  Valid versions: 0-1.
  Flexible versions: 0+.

  Version 1 adds MemberType field to ConsumerGroupDescribeResponse (KIP-1099).
  For ConsumerGroupDescribeRequest, version 1 is same as version 0.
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
