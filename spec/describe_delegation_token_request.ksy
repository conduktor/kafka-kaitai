# Generated from Apache Kafka 4.4.0, DescribeDelegationTokenRequest.json. DO NOT EDIT.
meta:
  id: describe_delegation_token_request
  title: Kafka DescribeDelegationTokenRequest
  license: Apache-2.0
  ks-version: "0.11"
  imports:
    - array_length
    - kafka_string
    - tagged_field
    - unsigned_varint
  endian: be
doc: |-
  Valid versions: 1-3.
  Flexible versions: 2+.

  Version 0 was removed in Apache Kafka 4.0, Version 1 is the new baseline.
  Version 1 is the same as version 0.
  Version 2 adds flexible version support
  Version 3 adds token requester into the response
params:
  - id: api_version
    type: s2
seq:
  - id: num_owners
    type: array_length(api_version >= 2)
  - id: owners
    -orig-id: Owners
    type: describe_delegation_token_owner(api_version)
    repeat: expr
    repeat-expr: num_owners.value
    if: num_owners.value >= 0
    doc: Each owner that we want to describe delegation tokens for, or null to describe all tokens. Nullable.
  - id: num_tagged_fields
    type: unsigned_varint
    if: api_version >= 2
  - id: tagged_fields
    type: tagged_field
    repeat: expr
    repeat-expr: num_tagged_fields.value
    if: api_version >= 2
types:
  describe_delegation_token_owner:
    params:
      - id: api_version
        type: s2
    seq:
      - id: principal_type
        -orig-id: PrincipalType
        type: kafka_string(api_version >= 2)
        doc: The owner principal type.
      - id: principal_name
        -orig-id: PrincipalName
        type: kafka_string(api_version >= 2)
        doc: The owner principal name.
      - id: num_tagged_fields
        type: unsigned_varint
        if: api_version >= 2
      - id: tagged_fields
        type: tagged_field
        repeat: expr
        repeat-expr: num_tagged_fields.value
        if: api_version >= 2
