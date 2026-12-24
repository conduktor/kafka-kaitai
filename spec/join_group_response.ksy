# Generated from Apache Kafka 4.4.0, JoinGroupResponse.json. DO NOT EDIT.
meta:
  id: join_group_response
  title: Kafka JoinGroupResponse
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
  Valid versions: 0-9.
  Flexible versions: 6+.

  Version 1 is the same as version 0.

  Version 2 adds throttle time.

  Starting in version 3, on quota violation, brokers send out responses before throttling.

  Starting in version 4, the client needs to issue a second request to join group
  with assigned id.

  Version 5 is bumped to apply group.instance.id to identify member across restarts.

  Version 6 is the first flexible version.

  Starting from version 7, the broker sends back the Protocol Type to the client (KIP-559).

  Version 8 is the same as version 7.

  Version 9 adds the SkipAssignment field.
params:
  - id: api_version
    type: s2
seq:
  - id: throttle_time_ms
    -orig-id: ThrottleTimeMs
    type: s4
    if: api_version >= 2
    doc: The duration in milliseconds for which the request was throttled due to a quota violation, or zero if the request did not violate any quota.
  - id: error_code
    -orig-id: ErrorCode
    type: s2
    doc: The error code, or 0 if there was no error.
  - id: generation_id
    -orig-id: GenerationId
    -default: "-1"
    type: s4
    doc: The generation ID of the group.
  - id: protocol_type
    -orig-id: ProtocolType
    -default: "null"
    type: kafka_string(true)
    if: api_version >= 7
    doc: The group protocol name. Nullable.
  - id: protocol_name
    -orig-id: ProtocolName
    type: kafka_string(api_version >= 6)
    doc: The group protocol selected by the coordinator. Nullable in versions 7-9.
  - id: leader
    -orig-id: Leader
    type: kafka_string(api_version >= 6)
    doc: The leader of the group.
  - id: skip_assignment
    -orig-id: SkipAssignment
    -default: "false"
    type: u1
    if: api_version >= 9
    doc: True if the leader must skip running the assignment. Boolean.
  - id: member_id
    -orig-id: MemberId
    type: kafka_string(api_version >= 6)
    doc: The member ID assigned by the group coordinator.
  - id: num_members
    type: array_length(api_version >= 6)
  - id: members
    -orig-id: Members
    type: join_group_response_member(api_version)
    repeat: expr
    repeat-expr: num_members.value
    doc: The group members.
  - id: num_tagged_fields
    type: unsigned_varint
    if: api_version >= 6
  - id: tagged_fields
    type: tagged_field
    repeat: expr
    repeat-expr: num_tagged_fields.value
    if: api_version >= 6
types:
  join_group_response_member:
    params:
      - id: api_version
        type: s2
    seq:
      - id: member_id
        -orig-id: MemberId
        type: kafka_string(api_version >= 6)
        doc: The group member ID.
      - id: group_instance_id
        -orig-id: GroupInstanceId
        -default: "null"
        type: kafka_string(api_version >= 6)
        if: api_version >= 5
        doc: The unique identifier of the consumer instance provided by end user. Nullable.
      - id: metadata
        -orig-id: Metadata
        type: kafka_bytes(api_version >= 6)
        doc: The group member metadata.
      - id: num_tagged_fields
        type: unsigned_varint
        if: api_version >= 6
      - id: tagged_fields
        type: tagged_field
        repeat: expr
        repeat-expr: num_tagged_fields.value
        if: api_version >= 6
