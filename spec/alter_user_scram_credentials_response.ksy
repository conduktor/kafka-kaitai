# Generated from Apache Kafka 4.4.0, AlterUserScramCredentialsResponse.json. DO NOT EDIT.
meta:
  id: alter_user_scram_credentials_response
  title: Kafka AlterUserScramCredentialsResponse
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
  - id: num_results
    type: array_length(true)
  - id: results
    -orig-id: Results
    type: alter_user_scram_credentials_result
    repeat: expr
    repeat-expr: num_results.value
    doc: The results for deletions and alterations, one per affected user.
  - id: num_tagged_fields
    type: unsigned_varint
  - id: tagged_fields
    type: tagged_field
    repeat: expr
    repeat-expr: num_tagged_fields.value
types:
  alter_user_scram_credentials_result:
    seq:
      - id: user
        -orig-id: User
        type: kafka_string(true)
        doc: The user name.
      - id: error_code
        -orig-id: ErrorCode
        type: s2
        doc: The error code.
      - id: error_message
        -orig-id: ErrorMessage
        type: kafka_string(true)
        doc: The error message, if any. Nullable.
      - id: num_tagged_fields
        type: unsigned_varint
      - id: tagged_fields
        type: tagged_field
        repeat: expr
        repeat-expr: num_tagged_fields.value
