# Generated from Apache Kafka 4.4.0, LeaveGroupResponse.json. DO NOT EDIT.
meta:
  id: leave_group_response
  title: Kafka LeaveGroupResponse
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
  Flexible versions: 4+.

  Version 1 adds the throttle time.

  Starting in version 2, on quota violation, brokers send out responses before throttling.

  Starting in version 3, we will make leave group request into batch mode and add group.instance.id.

  Version 4 is the first flexible version.

  Version 5 is the same as version 4.
params:
  - id: api_version
    type: s2
seq:
  - id: throttle_time_ms
    -orig-id: ThrottleTimeMs
    type: s4
    if: api_version >= 1
    doc: The duration in milliseconds for which the request was throttled due to a quota violation, or zero if the request did not violate any quota.
  - id: error_code
    -orig-id: ErrorCode
    type: s2
    doc: The error code, or 0 if there was no error.
  - id: num_members
    type: array_length(api_version >= 4)
    if: api_version >= 3
  - id: members
    -orig-id: Members
    type: member_response(api_version)
    repeat: expr
    repeat-expr: num_members.value
    if: api_version >= 3
    doc: List of leaving member responses.
  - id: num_tagged_fields
    type: unsigned_varint
    if: api_version >= 4
  - id: tagged_fields
    type: tagged_field
    repeat: expr
    repeat-expr: num_tagged_fields.value
    if: api_version >= 4
types:
  member_response:
    params:
      - id: api_version
        type: s2
    seq:
      - id: member_id
        -orig-id: MemberId
        type: kafka_string(api_version >= 4)
        doc: The member ID to remove from the group.
      - id: group_instance_id
        -orig-id: GroupInstanceId
        type: kafka_string(api_version >= 4)
        doc: The group instance ID to remove from the group. Nullable.
      - id: error_code
        -orig-id: ErrorCode
        type: s2
        doc: The error code, or 0 if there was no error.
      - id: num_tagged_fields
        type: unsigned_varint
        if: api_version >= 4
      - id: tagged_fields
        type: tagged_field
        repeat: expr
        repeat-expr: num_tagged_fields.value
        if: api_version >= 4
