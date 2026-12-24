# Generated from Apache Kafka 4.4.0, ListGroupsResponse.json. DO NOT EDIT.
meta:
  id: list_groups_response
  title: Kafka ListGroupsResponse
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
  Flexible versions: 3+.

  Version 1 adds the throttle time.

  Starting in version 2, on quota violation, brokers send out
  responses before throttling.

  Version 3 is the first flexible version.

  Version 4 adds the GroupState field (KIP-518).

  Version 5 adds the GroupType field (KIP-848).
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
  - id: num_groups
    type: array_length(api_version >= 3)
  - id: groups
    -orig-id: Groups
    type: listed_group(api_version)
    repeat: expr
    repeat-expr: num_groups.value
    doc: Each group in the response.
  - id: num_tagged_fields
    type: unsigned_varint
    if: api_version >= 3
  - id: tagged_fields
    type: tagged_field
    repeat: expr
    repeat-expr: num_tagged_fields.value
    if: api_version >= 3
types:
  listed_group:
    params:
      - id: api_version
        type: s2
    seq:
      - id: group_id
        -orig-id: GroupId
        -entity-type: groupId
        type: kafka_string(api_version >= 3)
        doc: The group ID.
      - id: protocol_type
        -orig-id: ProtocolType
        type: kafka_string(api_version >= 3)
        doc: The group protocol type.
      - id: group_state
        -orig-id: GroupState
        type: kafka_string(true)
        if: api_version >= 4
        doc: The group state name.
      - id: group_type
        -orig-id: GroupType
        type: kafka_string(true)
        if: api_version >= 5
        doc: The group type name.
      - id: num_tagged_fields
        type: unsigned_varint
        if: api_version >= 3
      - id: tagged_fields
        type: tagged_field
        repeat: expr
        repeat-expr: num_tagged_fields.value
        if: api_version >= 3
