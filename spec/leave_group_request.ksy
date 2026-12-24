# Generated from Apache Kafka 4.4.0, LeaveGroupRequest.json. DO NOT EDIT.
meta:
  id: leave_group_request
  title: Kafka LeaveGroupRequest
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

  Version 1 and 2 are the same as version 0.

  Version 3 defines batch processing scheme with group.instance.id + member.id for identity

  Version 4 is the first flexible version.

  Version 5 adds the Reason field (KIP-800).
params:
  - id: api_version
    type: s2
seq:
  - id: group_id
    -orig-id: GroupId
    -entity-type: groupId
    type: kafka_string(api_version >= 4)
    doc: The ID of the group to leave.
  - id: member_id
    -orig-id: MemberId
    type: kafka_string(false)
    if: api_version <= 2
    doc: The member ID to remove from the group.
  - id: num_members
    type: array_length(api_version >= 4)
    if: api_version >= 3
  - id: members
    -orig-id: Members
    type: member_identity(api_version)
    repeat: expr
    repeat-expr: num_members.value
    if: api_version >= 3
    doc: List of leaving member identities.
  - id: num_tagged_fields
    type: unsigned_varint
    if: api_version >= 4
  - id: tagged_fields
    type: tagged_field
    repeat: expr
    repeat-expr: num_tagged_fields.value
    if: api_version >= 4
types:
  member_identity:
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
        -default: "null"
        type: kafka_string(api_version >= 4)
        doc: The group instance ID to remove from the group. Nullable.
      - id: reason
        -orig-id: Reason
        -default: "null"
        type: kafka_string(true)
        if: api_version >= 5
        doc: The reason why the member left the group. Nullable.
      - id: num_tagged_fields
        type: unsigned_varint
        if: api_version >= 4
      - id: tagged_fields
        type: tagged_field
        repeat: expr
        repeat-expr: num_tagged_fields.value
        if: api_version >= 4
