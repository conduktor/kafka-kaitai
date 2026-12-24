# Generated from Apache Kafka 4.4.0, CreateAclsRequest.json. DO NOT EDIT.
meta:
  id: create_acls_request
  title: Kafka CreateAclsRequest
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
  Version 1 adds resource pattern type.
  Version 2 enables flexible versions.
  Version 3 adds user resource type.
params:
  - id: api_version
    type: s2
seq:
  - id: num_creations
    type: array_length(api_version >= 2)
  - id: creations
    -orig-id: Creations
    type: acl_creation(api_version)
    repeat: expr
    repeat-expr: num_creations.value
    doc: The ACLs that we want to create.
  - id: num_tagged_fields
    type: unsigned_varint
    if: api_version >= 2
  - id: tagged_fields
    type: tagged_field
    repeat: expr
    repeat-expr: num_tagged_fields.value
    if: api_version >= 2
types:
  acl_creation:
    params:
      - id: api_version
        type: s2
    seq:
      - id: resource_type
        -orig-id: ResourceType
        type: s1
        doc: The type of the resource.
      - id: resource_name
        -orig-id: ResourceName
        type: kafka_string(api_version >= 2)
        doc: The resource name for the ACL.
      - id: resource_pattern_type
        -orig-id: ResourcePatternType
        -default: "3"
        type: s1
        doc: The pattern type for the ACL.
      - id: principal
        -orig-id: Principal
        type: kafka_string(api_version >= 2)
        doc: The principal for the ACL.
      - id: host
        -orig-id: Host
        type: kafka_string(api_version >= 2)
        doc: The host for the ACL.
      - id: operation
        -orig-id: Operation
        type: s1
        doc: The operation type for the ACL (read, write, etc.).
      - id: permission_type
        -orig-id: PermissionType
        type: s1
        doc: The permission type for the ACL (allow, deny, etc.).
      - id: num_tagged_fields
        type: unsigned_varint
        if: api_version >= 2
      - id: tagged_fields
        type: tagged_field
        repeat: expr
        repeat-expr: num_tagged_fields.value
        if: api_version >= 2
