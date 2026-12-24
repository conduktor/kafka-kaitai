# Generated from Apache Kafka 4.4.0, HeartbeatRequest.json. DO NOT EDIT.
meta:
  id: heartbeat_request
  title: Kafka HeartbeatRequest
  license: Apache-2.0
  ks-version: "0.11"
  imports:
    - kafka_string
    - tagged_field
    - unsigned_varint
  endian: be
doc: |-
  Valid versions: 0-4.
  Flexible versions: 4+.

  Version 1 and version 2 are the same as version 0.

  Starting from version 3, we add a new field called groupInstanceId to indicate member identity across restarts.

  Version 4 is the first flexible version.
params:
  - id: api_version
    type: s2
seq:
  - id: group_id
    -orig-id: GroupId
    -entity-type: groupId
    type: kafka_string(api_version >= 4)
    doc: The group id.
  - id: generation_id
    -orig-id: GenerationId
    type: s4
    doc: The generation of the group.
  - id: member_id
    -orig-id: MemberId
    type: kafka_string(api_version >= 4)
    doc: The member ID.
  - id: group_instance_id
    -orig-id: GroupInstanceId
    -default: "null"
    type: kafka_string(api_version >= 4)
    if: api_version >= 3
    doc: The unique identifier of the consumer instance provided by end user. Nullable.
  - id: num_tagged_fields
    type: unsigned_varint
    if: api_version >= 4
  - id: tagged_fields
    type: tagged_field
    repeat: expr
    repeat-expr: num_tagged_fields.value
    if: api_version >= 4
