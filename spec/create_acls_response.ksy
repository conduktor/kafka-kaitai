# Generated from Apache Kafka 4.4.0, CreateAclsResponse.json. DO NOT EDIT.
meta:
  id: create_acls_response
  title: Kafka CreateAclsResponse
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
  Starting in version 1, on quota violation, brokers send out responses before throttling.
  Version 2 enables flexible versions.
  Version 3 adds user resource type.
params:
  - id: api_version
    type: s2
seq:
  - id: throttle_time_ms
    -orig-id: ThrottleTimeMs
    type: s4
    doc: The duration in milliseconds for which the request was throttled due to a quota violation, or zero if the request did not violate any quota.
  - id: num_results
    type: array_length(api_version >= 2)
  - id: results
    -orig-id: Results
    type: acl_creation_result(api_version)
    repeat: expr
    repeat-expr: num_results.value
    doc: The results for each ACL creation.
  - id: num_tagged_fields
    type: unsigned_varint
    if: api_version >= 2
  - id: tagged_fields
    type: tagged_field
    repeat: expr
    repeat-expr: num_tagged_fields.value
    if: api_version >= 2
types:
  acl_creation_result:
    params:
      - id: api_version
        type: s2
    seq:
      - id: error_code
        -orig-id: ErrorCode
        type: s2
        doc: The result error, or zero if there was no error.
      - id: error_message
        -orig-id: ErrorMessage
        type: kafka_string(api_version >= 2)
        doc: The result message, or null if there was no error. Nullable.
      - id: num_tagged_fields
        type: unsigned_varint
        if: api_version >= 2
      - id: tagged_fields
        type: tagged_field
        repeat: expr
        repeat-expr: num_tagged_fields.value
        if: api_version >= 2
