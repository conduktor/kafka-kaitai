# Generated from Apache Kafka 4.4.0, DefaultPrincipalData.json. DO NOT EDIT.
meta:
  id: default_principal_data
  title: Kafka DefaultPrincipalData
  license: Apache-2.0
  ks-version: "0.11"
  imports:
    - kafka_string
    - tagged_field
    - unsigned_varint
  endian: be
doc: |-
  Valid versions: 0.
  Flexible versions: 0+.

  The encoding format for default Kafka principal in
  org.apache.kafka.common.security.authenticator.DefaultKafkaPrincipalBuilder.
params:
  - id: api_version
    type: s2
seq:
  - id: type_
    -orig-id: Type
    type: kafka_string(true)
    doc: The principal type.
  - id: name
    -orig-id: Name
    type: kafka_string(true)
    doc: The principal name.
  - id: token_authenticated
    -orig-id: TokenAuthenticated
    type: u1
    doc: Whether the principal was authenticated by a delegation token on the forwarding broker. Boolean.
  - id: num_tagged_fields
    type: unsigned_varint
  - id: tagged_fields
    type: tagged_field
    repeat: expr
    repeat-expr: num_tagged_fields.value
