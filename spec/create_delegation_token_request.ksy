# Generated from Apache Kafka 4.4.0, CreateDelegationTokenRequest.json. DO NOT EDIT.
meta:
  id: create_delegation_token_request
  title: Kafka CreateDelegationTokenRequest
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

  Version 2 is the first flexible version.

  Version 3 adds owner principal
params:
  - id: api_version
    type: s2
seq:
  - id: owner_principal_type
    -orig-id: OwnerPrincipalType
    type: kafka_string(true)
    if: api_version >= 3
    doc: The principal type of the owner of the token. If it's null it defaults to the token request principal. Nullable.
  - id: owner_principal_name
    -orig-id: OwnerPrincipalName
    type: kafka_string(true)
    if: api_version >= 3
    doc: The principal name of the owner of the token. If it's null it defaults to the token request principal. Nullable.
  - id: num_renewers
    type: array_length(api_version >= 2)
  - id: renewers
    -orig-id: Renewers
    type: creatable_renewers(api_version)
    repeat: expr
    repeat-expr: num_renewers.value
    doc: A list of those who are allowed to renew this token before it expires.
  - id: max_lifetime_ms
    -orig-id: MaxLifetimeMs
    type: s8
    doc: The maximum lifetime of the token in milliseconds, or -1 to use the server side default.
  - id: num_tagged_fields
    type: unsigned_varint
    if: api_version >= 2
  - id: tagged_fields
    type: tagged_field
    repeat: expr
    repeat-expr: num_tagged_fields.value
    if: api_version >= 2
types:
  creatable_renewers:
    params:
      - id: api_version
        type: s2
    seq:
      - id: principal_type
        -orig-id: PrincipalType
        type: kafka_string(api_version >= 2)
        doc: The type of the Kafka principal.
      - id: principal_name
        -orig-id: PrincipalName
        type: kafka_string(api_version >= 2)
        doc: The name of the Kafka principal.
      - id: num_tagged_fields
        type: unsigned_varint
        if: api_version >= 2
      - id: tagged_fields
        type: tagged_field
        repeat: expr
        repeat-expr: num_tagged_fields.value
        if: api_version >= 2
