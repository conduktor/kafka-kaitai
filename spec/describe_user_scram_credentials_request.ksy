# Generated from Apache Kafka 4.4.0, DescribeUserScramCredentialsRequest.json. DO NOT EDIT.
meta:
  id: describe_user_scram_credentials_request
  title: Kafka DescribeUserScramCredentialsRequest
  license: Apache-2.0
  ks-version: "0.11"
  imports:
    - array_length
    - kafka_string
    - tagged_field
    - unsigned_varint
  endian: be
doc: |-
  Valid versions: 0.
  Flexible versions: 0+.
params:
  - id: api_version
    type: s2
seq:
  - id: num_users
    type: array_length(true)
  - id: users
    -orig-id: Users
    type: user_name
    repeat: expr
    repeat-expr: num_users.value
    if: num_users.value >= 0
    doc: The users to describe, or null/empty to describe all users. Nullable.
  - id: num_tagged_fields
    type: unsigned_varint
  - id: tagged_fields
    type: tagged_field
    repeat: expr
    repeat-expr: num_tagged_fields.value
types:
  user_name:
    seq:
      - id: name
        -orig-id: Name
        type: kafka_string(true)
        doc: The user name.
      - id: num_tagged_fields
        type: unsigned_varint
      - id: tagged_fields
        type: tagged_field
        repeat: expr
        repeat-expr: num_tagged_fields.value
