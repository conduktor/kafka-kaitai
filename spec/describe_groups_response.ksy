# Generated from Apache Kafka 4.4.0, DescribeGroupsResponse.json. DO NOT EDIT.
meta:
  id: describe_groups_response
  title: Kafka DescribeGroupsResponse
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
  Valid versions: 0-6.
  Flexible versions: 5+.

  Version 1 added throttle time.

  Starting in version 2, on quota violation, brokers send out responses before throttling.

  Starting in version 3, brokers can send authorized operations.

  Starting in version 4, the response will optionally include group.instance.id info for members.

  Version 5 is the first flexible version.

  Version 6 returns error code GROUP_ID_NOT_FOUND if the group ID is not found (KIP-1043).
params:
  - id: api_version
    type: s2
seq:
  - id: throttle_time_ms
    -orig-id: ThrottleTimeMs
    type: s4
    if: api_version >= 1
    doc: The duration in milliseconds for which the request was throttled due to a quota violation, or zero if the request did not violate any quota.
  - id: num_groups
    type: array_length(api_version >= 5)
  - id: groups
    -orig-id: Groups
    type: described_group(api_version)
    repeat: expr
    repeat-expr: num_groups.value
    doc: Each described group.
  - id: num_tagged_fields
    type: unsigned_varint
    if: api_version >= 5
  - id: tagged_fields
    type: tagged_field
    repeat: expr
    repeat-expr: num_tagged_fields.value
    if: api_version >= 5
types:
  described_group:
    params:
      - id: api_version
        type: s2
    seq:
      - id: error_code
        -orig-id: ErrorCode
        type: s2
        doc: The describe error, or 0 if there was no error.
      - id: error_message
        -orig-id: ErrorMessage
        -default: "null"
        type: kafka_string(true)
        if: api_version >= 6
        doc: The describe error message, or null if there was no error. Nullable.
      - id: group_id
        -orig-id: GroupId
        -entity-type: groupId
        type: kafka_string(api_version >= 5)
        doc: The group ID string.
      - id: group_state
        -orig-id: GroupState
        type: kafka_string(api_version >= 5)
        doc: The group state string, or the empty string.
      - id: protocol_type
        -orig-id: ProtocolType
        type: kafka_string(api_version >= 5)
        doc: The group protocol type, or the empty string.
      - id: protocol_data
        -orig-id: ProtocolData
        type: kafka_string(api_version >= 5)
        doc: The group protocol data, or the empty string.
      - id: num_members
        type: array_length(api_version >= 5)
      - id: members
        -orig-id: Members
        type: described_group_member(api_version)
        repeat: expr
        repeat-expr: num_members.value
        doc: The group members.
      - id: authorized_operations
        -orig-id: AuthorizedOperations
        -default: "-2147483648"
        type: s4
        if: api_version >= 3
        doc: 32-bit bitfield to represent authorized operations for this group.
      - id: num_tagged_fields
        type: unsigned_varint
        if: api_version >= 5
      - id: tagged_fields
        type: tagged_field
        repeat: expr
        repeat-expr: num_tagged_fields.value
        if: api_version >= 5
  described_group_member:
    params:
      - id: api_version
        type: s2
    seq:
      - id: member_id
        -orig-id: MemberId
        type: kafka_string(api_version >= 5)
        doc: The member id.
      - id: group_instance_id
        -orig-id: GroupInstanceId
        -default: "null"
        type: kafka_string(api_version >= 5)
        if: api_version >= 4
        doc: The unique identifier of the consumer instance provided by end user. Nullable.
      - id: client_id
        -orig-id: ClientId
        type: kafka_string(api_version >= 5)
        doc: The client ID used in the member's latest join group request.
      - id: client_host
        -orig-id: ClientHost
        type: kafka_string(api_version >= 5)
        doc: The client host.
      - id: member_metadata
        -orig-id: MemberMetadata
        type: kafka_bytes(api_version >= 5)
        doc: The metadata corresponding to the current group protocol in use.
      - id: member_assignment
        -orig-id: MemberAssignment
        type: kafka_bytes(api_version >= 5)
        doc: The current assignment provided by the group leader.
      - id: num_tagged_fields
        type: unsigned_varint
        if: api_version >= 5
      - id: tagged_fields
        type: tagged_field
        repeat: expr
        repeat-expr: num_tagged_fields.value
        if: api_version >= 5
