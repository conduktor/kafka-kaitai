# Generated from Apache Kafka 4.4.0, SyncGroupRequest.json. DO NOT EDIT.
meta:
  id: sync_group_request
  title: Kafka SyncGroupRequest
  license: Apache-2.0
  ks-version: "0.11"
  imports:
    - array_length
    - kafka_bytes
    - kafka_string
    - tagged_field
    - unsigned_varint
  endian: be
doc: |-
  Valid versions: 0-5.
  Flexible versions: 4+.

  Versions 1 and 2 are the same as version 0.

  Starting from version 3, we add a new field called groupInstanceId to indicate member identity across restarts.

  Version 4 is the first flexible version.

  Starting from version 5, the client sends the Protocol Type and the Protocol Name
  to the broker (KIP-559). The broker will reject the request if they are inconsistent
  with the Type and Name known by the broker.
params:
  - id: api_version
    type: s2
seq:
  - id: group_id
    -orig-id: GroupId
    -entity-type: groupId
    type: kafka_string(api_version >= 4)
    doc: The unique group identifier.
  - id: generation_id
    -orig-id: GenerationId
    type: s4
    doc: The generation of the group.
  - id: member_id
    -orig-id: MemberId
    type: kafka_string(api_version >= 4)
    doc: The member ID assigned by the group.
  - id: group_instance_id
    -orig-id: GroupInstanceId
    -default: "null"
    type: kafka_string(api_version >= 4)
    if: api_version >= 3
    doc: The unique identifier of the consumer instance provided by end user. Nullable.
  - id: protocol_type
    -orig-id: ProtocolType
    -default: "null"
    type: kafka_string(true)
    if: api_version >= 5
    doc: The group protocol type. Nullable.
  - id: protocol_name
    -orig-id: ProtocolName
    -default: "null"
    type: kafka_string(true)
    if: api_version >= 5
    doc: The group protocol name. Nullable.
  - id: num_assignments
    type: array_length(api_version >= 4)
  - id: assignments
    -orig-id: Assignments
    type: sync_group_request_assignment(api_version)
    repeat: expr
    repeat-expr: num_assignments.value
    doc: Each assignment.
  - id: num_tagged_fields
    type: unsigned_varint
    if: api_version >= 4
  - id: tagged_fields
    type: tagged_field
    repeat: expr
    repeat-expr: num_tagged_fields.value
    if: api_version >= 4
types:
  sync_group_request_assignment:
    params:
      - id: api_version
        type: s2
    seq:
      - id: member_id
        -orig-id: MemberId
        type: kafka_string(api_version >= 4)
        doc: The ID of the member to assign.
      - id: assignment
        -orig-id: Assignment
        type: kafka_bytes(api_version >= 4)
        doc: The member assignment.
      - id: num_tagged_fields
        type: unsigned_varint
        if: api_version >= 4
      - id: tagged_fields
        type: tagged_field
        repeat: expr
        repeat-expr: num_tagged_fields.value
        if: api_version >= 4
