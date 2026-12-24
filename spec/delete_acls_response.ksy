# Generated from Apache Kafka 4.4.0, DeleteAclsResponse.json. DO NOT EDIT.
meta:
  id: delete_acls_response
  title: Kafka DeleteAclsResponse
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
  Version 1 adds the resource pattern type.
  Starting in version 1, on quota violation, brokers send out responses before throttling.
  Version 2 enables flexible versions.
  Version 3 adds the user resource type.
params:
  - id: api_version
    type: s2
seq:
  - id: throttle_time_ms
    -orig-id: ThrottleTimeMs
    type: s4
    doc: The duration in milliseconds for which the request was throttled due to a quota violation, or zero if the request did not violate any quota.
  - id: num_filter_results
    type: array_length(api_version >= 2)
  - id: filter_results
    -orig-id: FilterResults
    type: delete_acls_filter_result(api_version)
    repeat: expr
    repeat-expr: num_filter_results.value
    doc: The results for each filter.
  - id: num_tagged_fields
    type: unsigned_varint
    if: api_version >= 2
  - id: tagged_fields
    type: tagged_field
    repeat: expr
    repeat-expr: num_tagged_fields.value
    if: api_version >= 2
types:
  delete_acls_filter_result:
    params:
      - id: api_version
        type: s2
    seq:
      - id: error_code
        -orig-id: ErrorCode
        type: s2
        doc: The error code, or 0 if the filter succeeded.
      - id: error_message
        -orig-id: ErrorMessage
        type: kafka_string(api_version >= 2)
        doc: The error message, or null if the filter succeeded. Nullable.
      - id: num_matching_acls
        type: array_length(api_version >= 2)
      - id: matching_acls
        -orig-id: MatchingAcls
        type: delete_acls_matching_acl(api_version)
        repeat: expr
        repeat-expr: num_matching_acls.value
        doc: The ACLs which matched this filter.
      - id: num_tagged_fields
        type: unsigned_varint
        if: api_version >= 2
      - id: tagged_fields
        type: tagged_field
        repeat: expr
        repeat-expr: num_tagged_fields.value
        if: api_version >= 2
  delete_acls_matching_acl:
    params:
      - id: api_version
        type: s2
    seq:
      - id: error_code
        -orig-id: ErrorCode
        type: s2
        doc: The deletion error code, or 0 if the deletion succeeded.
      - id: error_message
        -orig-id: ErrorMessage
        type: kafka_string(api_version >= 2)
        doc: The deletion error message, or null if the deletion succeeded. Nullable.
      - id: resource_type
        -orig-id: ResourceType
        type: s1
        doc: The ACL resource type.
      - id: resource_name
        -orig-id: ResourceName
        type: kafka_string(api_version >= 2)
        doc: The ACL resource name.
      - id: pattern_type
        -orig-id: PatternType
        -default: "3"
        type: s1
        doc: The ACL resource pattern type.
      - id: principal
        -orig-id: Principal
        type: kafka_string(api_version >= 2)
        doc: The ACL principal.
      - id: host
        -orig-id: Host
        type: kafka_string(api_version >= 2)
        doc: The ACL host.
      - id: operation
        -orig-id: Operation
        type: s1
        doc: The ACL operation.
      - id: permission_type
        -orig-id: PermissionType
        type: s1
        doc: The ACL permission type.
      - id: num_tagged_fields
        type: unsigned_varint
        if: api_version >= 2
      - id: tagged_fields
        type: tagged_field
        repeat: expr
        repeat-expr: num_tagged_fields.value
        if: api_version >= 2
