# Generated from Apache Kafka 4.4.0, DeleteGroupsResponse.json. DO NOT EDIT.
meta:
  id: delete_groups_response
  title: Kafka DeleteGroupsResponse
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

  Starting in version 1, on quota violation, brokers send out responses before throttling.

  Version 2 is the first flexible version.

  Version 3 adds the per-group ErrorMessage field so the broker can surface a cause
  string when GROUP_DELETION_FAILED (or any other non-NONE error) is returned for a group.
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
    type: deletable_group_result(api_version)
    repeat: expr
    repeat-expr: num_results.value
    doc: The deletion results.
  - id: num_tagged_fields
    type: unsigned_varint
    if: api_version >= 2
  - id: tagged_fields
    type: tagged_field
    repeat: expr
    repeat-expr: num_tagged_fields.value
    if: api_version >= 2
types:
  deletable_group_result:
    params:
      - id: api_version
        type: s2
    seq:
      - id: group_id
        -orig-id: GroupId
        -entity-type: groupId
        type: kafka_string(api_version >= 2)
        doc: The group id.
      - id: error_code
        -orig-id: ErrorCode
        type: s2
        doc: The deletion error, or 0 if the deletion succeeded.
      - id: error_message
        -orig-id: ErrorMessage
        -default: "null"
        type: kafka_string(true)
        if: api_version >= 3
        doc: The error message, or null if there was no error. Nullable.
      - id: num_tagged_fields
        type: unsigned_varint
        if: api_version >= 2
      - id: tagged_fields
        type: tagged_field
        repeat: expr
        repeat-expr: num_tagged_fields.value
        if: api_version >= 2
