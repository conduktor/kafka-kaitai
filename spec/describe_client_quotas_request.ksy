# Generated from Apache Kafka 4.4.0, DescribeClientQuotasRequest.json. DO NOT EDIT.
meta:
  id: describe_client_quotas_request
  title: Kafka DescribeClientQuotasRequest
  license: Apache-2.0
  ks-version: "0.11"
  imports:
    - array_length
    - kafka_string
    - tagged_field
    - unsigned_varint
  endian: be
doc: |-
  Valid versions: 0-1.
  Flexible versions: 1+.

  Version 1 enables flexible versions.
params:
  - id: api_version
    type: s2
seq:
  - id: num_components
    type: array_length(api_version >= 1)
  - id: components
    -orig-id: Components
    type: component_data(api_version)
    repeat: expr
    repeat-expr: num_components.value
    doc: Filter components to apply to quota entities.
  - id: strict
    -orig-id: Strict
    type: u1
    doc: Whether the match is strict, i.e. should exclude entities with unspecified entity types. Boolean.
  - id: num_tagged_fields
    type: unsigned_varint
    if: api_version >= 1
  - id: tagged_fields
    type: tagged_field
    repeat: expr
    repeat-expr: num_tagged_fields.value
    if: api_version >= 1
types:
  component_data:
    params:
      - id: api_version
        type: s2
    seq:
      - id: entity_type
        -orig-id: EntityType
        type: kafka_string(api_version >= 1)
        doc: The entity type that the filter component applies to.
      - id: match_type
        -orig-id: MatchType
        type: s1
        doc: How to match the entity {0 = exact name, 1 = default name, 2 = any specified name}.
      - id: match_
        -orig-id: Match
        type: kafka_string(api_version >= 1)
        doc: The string to match against, or null if unused for the match type. Nullable.
      - id: num_tagged_fields
        type: unsigned_varint
        if: api_version >= 1
      - id: tagged_fields
        type: tagged_field
        repeat: expr
        repeat-expr: num_tagged_fields.value
        if: api_version >= 1
