# Generated from Apache Kafka 4.4.0, SaslHandshakeResponse.json. DO NOT EDIT.
meta:
  id: sasl_handshake_response
  title: Kafka SaslHandshakeResponse
  license: Apache-2.0
  ks-version: "0.11"
  imports:
    - array_length
    - kafka_string
  endian: be
doc: |-
  Valid versions: 0-1.
  Flexible versions: none.

  Version 1 is the same as version 0.
  NOTE: Version cannot be easily bumped due to incorrect
  client negotiation for clients <= 2.4.
  See https://issues.apache.org/jira/browse/KAFKA-9577
params:
  - id: api_version
    type: s2
seq:
  - id: error_code
    -orig-id: ErrorCode
    type: s2
    doc: The error code, or 0 if there was no error.
  - id: num_mechanisms
    type: array_length(false)
  - id: mechanisms
    -orig-id: Mechanisms
    type: kafka_string(false)
    repeat: expr
    repeat-expr: num_mechanisms.value
    doc: The mechanisms enabled in the server.
