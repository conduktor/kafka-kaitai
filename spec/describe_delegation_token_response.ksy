# Generated from Apache Kafka 4.4.0, DescribeDelegationTokenResponse.json. DO NOT EDIT.
meta:
  id: describe_delegation_token_response
  title: Kafka DescribeDelegationTokenResponse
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
  Valid versions: 1-3.
  Flexible versions: 2+.

  Version 0 was removed in Apache Kafka 4.0, Version 1 is the new baseline.
  Starting in version 1, on quota violation, brokers send out responses before throttling.
  Version 2 adds flexible version support
  Version 3 adds token requester details
params:
  - id: api_version
    type: s2
seq:
  - id: error_code
    -orig-id: ErrorCode
    type: s2
    doc: The error code, or 0 if there was no error.
  - id: num_tokens
    type: array_length(api_version >= 2)
  - id: tokens
    -orig-id: Tokens
    type: described_delegation_token(api_version)
    repeat: expr
    repeat-expr: num_tokens.value
    doc: The tokens.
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
types:
  described_delegation_token:
    params:
      - id: api_version
        type: s2
    seq:
      - id: principal_type
        -orig-id: PrincipalType
        type: kafka_string(api_version >= 2)
        doc: The token principal type.
      - id: principal_name
        -orig-id: PrincipalName
        type: kafka_string(api_version >= 2)
        doc: The token principal name.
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
      - id: issue_timestamp
        -orig-id: IssueTimestamp
        type: s8
        doc: The token issue timestamp in milliseconds.
      - id: expiry_timestamp
        -orig-id: ExpiryTimestamp
        type: s8
        doc: The token expiry timestamp in milliseconds.
      - id: max_timestamp
        -orig-id: MaxTimestamp
        type: s8
        doc: The token maximum timestamp length in milliseconds.
      - id: token_id
        -orig-id: TokenId
        type: kafka_string(api_version >= 2)
        doc: The token ID.
      - id: hmac
        -orig-id: Hmac
        type: kafka_bytes(api_version >= 2)
        doc: The token HMAC.
      - id: num_renewers
        type: array_length(api_version >= 2)
      - id: renewers
        -orig-id: Renewers
        type: described_delegation_token_renewer(api_version)
        repeat: expr
        repeat-expr: num_renewers.value
        doc: Those who are able to renew this token before it expires.
      - id: num_tagged_fields
        type: unsigned_varint
        if: api_version >= 2
      - id: tagged_fields
        type: tagged_field
        repeat: expr
        repeat-expr: num_tagged_fields.value
        if: api_version >= 2
  described_delegation_token_renewer:
    params:
      - id: api_version
        type: s2
    seq:
      - id: principal_type
        -orig-id: PrincipalType
        type: kafka_string(api_version >= 2)
        doc: The renewer principal type.
      - id: principal_name
        -orig-id: PrincipalName
        type: kafka_string(api_version >= 2)
        doc: The renewer principal name.
      - id: num_tagged_fields
        type: unsigned_varint
        if: api_version >= 2
      - id: tagged_fields
        type: tagged_field
        repeat: expr
        repeat-expr: num_tagged_fields.value
        if: api_version >= 2
