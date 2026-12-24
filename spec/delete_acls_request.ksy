# Generated from Apache Kafka 4.4.0, DeleteAclsRequest.json. DO NOT EDIT.
meta:
  id: delete_acls_request
  title: Kafka DeleteAclsRequest
  license: Apache-2.0
  ks-version: "0.11"
  imports:
    - array_length
    - kafka_string
    - tagged_field
    - unsigned_varint
  endian: be
doc: |-
  Valid versions: 1-3.
  Flexible versions: 2+.

  Version 0 was removed in Apache Kafka 4.0, Version 1 is the new baseline.
  Version 1 adds the pattern type.
  Version 2 enables flexible versions.
  Version 3 adds the user resource type.
params:
  - id: api_version
    type: s2
seq:
  - id: num_filters
    type: array_length(api_version >= 2)
  - id: filters
    -orig-id: Filters
    type: delete_acls_filter(api_version)
    repeat: expr
    repeat-expr: num_filters.value
    doc: The filters to use when deleting ACLs.
  - id: num_tagged_fields
    type: unsigned_varint
    if: api_version >= 2
  - id: tagged_fields
    type: tagged_field
    repeat: expr
    repeat-expr: num_tagged_fields.value
    if: api_version >= 2
types:
  delete_acls_filter:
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
        doc: The pattern type.
      - id: principal_filter
        -orig-id: PrincipalFilter
        type: kafka_string(api_version >= 2)
        doc: The principal filter, or null to accept all principals. Nullable.
      - id: host_filter
        -orig-id: HostFilter
        type: kafka_string(api_version >= 2)
        doc: The host filter, or null to accept all hosts. Nullable.
      - id: operation
        -orig-id: Operation
        type: s1
        doc: The ACL operation.
      - id: permission_type
        -orig-id: PermissionType
        type: s1
        doc: The permission type.
      - id: num_tagged_fields
        type: unsigned_varint
        if: api_version >= 2
      - id: tagged_fields
        type: tagged_field
        repeat: expr
        repeat-expr: num_tagged_fields.value
        if: api_version >= 2
