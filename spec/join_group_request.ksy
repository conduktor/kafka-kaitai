# Generated from Apache Kafka 4.4.0, JoinGroupRequest.json. DO NOT EDIT.
meta:
  id: join_group_request
  title: Kafka JoinGroupRequest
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

  Version 1 adds RebalanceTimeoutMs. Version 2 and 3 are the same as version 1.

  Starting from version 4, the client needs to issue a second request to join group

  Starting from version 5, we add a new field called groupInstanceId to indicate member identity across restarts.
  with assigned id.

  Version 6 is the first flexible version.

  Version 7 is the same as version 6.

  Version 8 adds the Reason field (KIP-800).

  Version 9 is the same as version 8.
params:
  - id: api_version
    type: s2
seq:
  - id: group_id
    -orig-id: GroupId
    -entity-type: groupId
    type: kafka_string(api_version >= 6)
    doc: The group identifier.
  - id: session_timeout_ms
    -orig-id: SessionTimeoutMs
    type: s4
    doc: The coordinator considers the consumer dead if it receives no heartbeat after this timeout in milliseconds.
  - id: rebalance_timeout_ms
    -orig-id: RebalanceTimeoutMs
    -default: "-1"
    type: s4
    if: api_version >= 1
    doc: The maximum time in milliseconds that the coordinator will wait for each member to rejoin when rebalancing the group.
  - id: member_id
    -orig-id: MemberId
    type: kafka_string(api_version >= 6)
    doc: The member id assigned by the group coordinator.
  - id: group_instance_id
    -orig-id: GroupInstanceId
    -default: "null"
    type: kafka_string(api_version >= 6)
    if: api_version >= 5
    doc: The unique identifier of the consumer instance provided by end user. Nullable.
  - id: protocol_type
    -orig-id: ProtocolType
    type: kafka_string(api_version >= 6)
    doc: The unique name the for class of protocols implemented by the group we want to join.
  - id: num_protocols
    type: array_length(api_version >= 6)
  - id: protocols
    -orig-id: Protocols
    type: join_group_request_protocol(api_version)
    repeat: expr
    repeat-expr: num_protocols.value
    doc: The list of protocols that the member supports.
  - id: reason
    -orig-id: Reason
    -default: "null"
    type: kafka_string(true)
    if: api_version >= 8
    doc: The reason why the member (re-)joins the group. Nullable.
  - id: num_tagged_fields
    type: unsigned_varint
    if: api_version >= 6
  - id: tagged_fields
    type: tagged_field
    repeat: expr
    repeat-expr: num_tagged_fields.value
    if: api_version >= 6
types:
  join_group_request_protocol:
    params:
      - id: api_version
        type: s2
    seq:
      - id: name
        -orig-id: Name
        type: kafka_string(api_version >= 6)
        doc: The protocol name.
      - id: metadata
        -orig-id: Metadata
        type: kafka_bytes(api_version >= 6)
        doc: The protocol metadata.
      - id: num_tagged_fields
        type: unsigned_varint
        if: api_version >= 6
      - id: tagged_fields
        type: tagged_field
        repeat: expr
        repeat-expr: num_tagged_fields.value
        if: api_version >= 6
