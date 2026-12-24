# Generated from Apache Kafka 4.4.0, SaslHandshakeRequest.json. DO NOT EDIT.
meta:
  id: sasl_handshake_request
  title: Kafka SaslHandshakeRequest
  license: Apache-2.0
  ks-version: "0.11"
  imports:
    - kafka_string
  endian: be
doc: |-
  Valid versions: 0-1.
  Flexible versions: none.

  Version 1 supports SASL_AUTHENTICATE.
  NOTE: Version cannot be easily bumped due to incorrect
  client negotiation for clients <= 2.4.
  See https://issues.apache.org/jira/browse/KAFKA-9577
params:
  - id: api_version
    type: s2
seq:
  - id: mechanism
    -orig-id: Mechanism
    type: kafka_string(false)
    doc: The SASL mechanism chosen by the client.
