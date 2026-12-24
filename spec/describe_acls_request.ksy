# Generated from Apache Kafka 4.4.0, DescribeAclsRequest.json. DO NOT EDIT.
meta:
  id: describe_acls_request
  title: Kafka DescribeAclsRequest
  license: Apache-2.0
  ks-version: "0.11"
  imports:
    - kafka_string
    - tagged_field
    - unsigned_varint
  endian: be
doc: |-
  Valid versions: 1-3.
  Flexible versions: 2+.

  Version 0 was removed in Apache Kafka 4.0, Version 1 is the new baseline.
  Version 1 adds resource pattern type.
  Version 2 enables flexible versions.
  Version 3 adds user resource type.
params:
  - id: api_version
    type: s2
seq:
  - id: resource_type_filter
    -orig-id: ResourceTypeFilter
    type: s1
    doc: The resource type.
  - id: resource_name_filter
    -orig-id: ResourceNameFilter
    type: kafka_string(api_version >= 2)
    doc: The resource name, or null to match any resource name. Nullable.
  - id: pattern_type_filter
    -orig-id: PatternTypeFilter
    -default: "3"
    type: s1
    doc: The resource pattern to match.
  - id: principal_filter
    -orig-id: PrincipalFilter
    type: kafka_string(api_version >= 2)
    doc: The principal to match, or null to match any principal. Nullable.
  - id: host_filter
    -orig-id: HostFilter
    type: kafka_string(api_version >= 2)
    doc: The host to match, or null to match any host. Nullable.
  - id: operation
    -orig-id: Operation
    type: s1
    doc: The operation to match.
  - id: permission_type
    -orig-id: PermissionType
    type: s1
    doc: The permission type to match.
  - id: num_tagged_fields
    type: unsigned_varint
    if: api_version >= 2
  - id: tagged_fields
    type: tagged_field
    repeat: expr
    repeat-expr: num_tagged_fields.value
    if: api_version >= 2
