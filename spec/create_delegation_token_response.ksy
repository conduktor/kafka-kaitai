# Generated from Apache Kafka 4.4.0, CreateDelegationTokenResponse.json. DO NOT EDIT.
meta:
  id: create_delegation_token_response
  title: Kafka CreateDelegationTokenResponse
  license: Apache-2.0
  ks-version: "0.11"
  imports:
    - kafka_bytes
    - kafka_string
    - tagged_field
    - unsigned_varint
  endian: be
doc: |-
  Valid versions: 1-3.
  Flexible versions: 2+.

  Version 0 was removed in Apache Kafka 4.0, Version 1 is the new baseline.

  Starting in version 1, on quota violation, brokers send out responses before throttling.

  Version 2 is the first flexible version.

  Version 3 adds token requester details
params:
  - id: api_version
    type: s2
seq:
  - id: error_code
    -orig-id: ErrorCode
    type: s2
    doc: The top-level error, or zero if there was no error.
  - id: principal_type
    -orig-id: PrincipalType
    type: kafka_string(api_version >= 2)
    doc: The principal type of the token owner.
  - id: principal_name
    -orig-id: PrincipalName
    type: kafka_string(api_version >= 2)
    doc: The name of the token owner.
  - id: token_requester_principal_type
    -orig-id: TokenRequesterPrincipalType
    type: kafka_string(true)
    if: api_version >= 3
    doc: The principal type of the requester of the token.
  - id: token_requester_principal_name
    -orig-id: TokenRequesterPrincipalName
    type: kafka_string(true)
    if: api_version >= 3
    doc: The principal type of the requester of the token.
  - id: issue_timestamp_ms
    -orig-id: IssueTimestampMs
    type: s8
    doc: When this token was generated.
  - id: expiry_timestamp_ms
    -orig-id: ExpiryTimestampMs
    type: s8
    doc: When this token expires.
  - id: max_timestamp_ms
    -orig-id: MaxTimestampMs
    type: s8
    doc: The maximum lifetime of this token.
  - id: token_id
    -orig-id: TokenId
    type: kafka_string(api_version >= 2)
    doc: The token UUID.
  - id: hmac
    -orig-id: Hmac
    type: kafka_bytes(api_version >= 2)
    doc: HMAC of the delegation token.
  - id: throttle_time_ms
    -orig-id: ThrottleTimeMs
    type: s4
    doc: The duration in milliseconds for which the request was throttled due to a quota violation, or zero if the request did not violate any quota.
  - id: num_tagged_fields
    type: unsigned_varint
    if: api_version >= 2
  - id: tagged_fields
    type: tagged_field
    repeat: expr
    repeat-expr: num_tagged_fields.value
    if: api_version >= 2
