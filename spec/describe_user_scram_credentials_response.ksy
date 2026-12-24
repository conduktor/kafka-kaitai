# Generated from Apache Kafka 4.4.0, DescribeUserScramCredentialsResponse.json. DO NOT EDIT.
meta:
  id: describe_user_scram_credentials_response
  title: Kafka DescribeUserScramCredentialsResponse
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
  - id: throttle_time_ms
    -orig-id: ThrottleTimeMs
    type: s4
    doc: The duration in milliseconds for which the request was throttled due to a quota violation, or zero if the request did not violate any quota.
  - id: error_code
    -orig-id: ErrorCode
    type: s2
    doc: The message-level error code, 0 except for user authorization or infrastructure issues.
  - id: error_message
    -orig-id: ErrorMessage
    type: kafka_string(true)
    doc: The message-level error message, if any. Nullable.
  - id: num_results
    type: array_length(true)
  - id: results
    -orig-id: Results
    type: describe_user_scram_credentials_result
    repeat: expr
    repeat-expr: num_results.value
    doc: The results for descriptions, one per user.
  - id: num_tagged_fields
    type: unsigned_varint
  - id: tagged_fields
    type: tagged_field
    repeat: expr
    repeat-expr: num_tagged_fields.value
types:
  describe_user_scram_credentials_result:
    seq:
      - id: user
        -orig-id: User
        type: kafka_string(true)
        doc: The user name.
      - id: error_code
        -orig-id: ErrorCode
        type: s2
        doc: The user-level error code.
      - id: error_message
        -orig-id: ErrorMessage
        type: kafka_string(true)
        doc: The user-level error message, if any. Nullable.
      - id: num_credential_infos
        type: array_length(true)
      - id: credential_infos
        -orig-id: CredentialInfos
        type: credential_info
        repeat: expr
        repeat-expr: num_credential_infos.value
        doc: The mechanism and related information associated with the user's SCRAM credentials.
      - id: num_tagged_fields
        type: unsigned_varint
      - id: tagged_fields
        type: tagged_field
        repeat: expr
        repeat-expr: num_tagged_fields.value
  credential_info:
    seq:
      - id: mechanism
        -orig-id: Mechanism
        type: s1
        doc: The SCRAM mechanism.
      - id: iterations
        -orig-id: Iterations
        type: s4
        doc: The number of iterations used in the SCRAM credential.
      - id: num_tagged_fields
        type: unsigned_varint
      - id: tagged_fields
        type: tagged_field
        repeat: expr
        repeat-expr: num_tagged_fields.value
