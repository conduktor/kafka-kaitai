# Generated from Apache Kafka 4.4.0, AlterClientQuotasRequest.json. DO NOT EDIT.
meta:
  id: alter_client_quotas_request
  title: Kafka AlterClientQuotasRequest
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
params:
  - id: api_version
    type: s2
seq:
  - id: num_entries
    type: array_length(api_version >= 1)
  - id: entries
    -orig-id: Entries
    type: entry_data(api_version)
    repeat: expr
    repeat-expr: num_entries.value
    doc: The quota configuration entries to alter.
  - id: validate_only
    -orig-id: ValidateOnly
    type: u1
    doc: Whether the alteration should be validated, but not performed. Boolean.
  - id: num_tagged_fields
    type: unsigned_varint
    if: api_version >= 1
  - id: tagged_fields
    type: tagged_field
    repeat: expr
    repeat-expr: num_tagged_fields.value
    if: api_version >= 1
types:
  entry_data:
    params:
      - id: api_version
        type: s2
    seq:
      - id: num_entity
        type: array_length(api_version >= 1)
      - id: entity
        -orig-id: Entity
        type: entity_data(api_version)
        repeat: expr
        repeat-expr: num_entity.value
        doc: The quota entity to alter.
      - id: num_ops
        type: array_length(api_version >= 1)
      - id: ops
        -orig-id: Ops
        type: op_data(api_version)
        repeat: expr
        repeat-expr: num_ops.value
        doc: An individual quota configuration entry to alter.
      - id: num_tagged_fields
        type: unsigned_varint
        if: api_version >= 1
      - id: tagged_fields
        type: tagged_field
        repeat: expr
        repeat-expr: num_tagged_fields.value
        if: api_version >= 1
  entity_data:
    params:
      - id: api_version
        type: s2
    seq:
      - id: entity_type
        -orig-id: EntityType
        type: kafka_string(api_version >= 1)
        doc: The entity type.
      - id: entity_name
        -orig-id: EntityName
        type: kafka_string(api_version >= 1)
        doc: The name of the entity, or null if the default. Nullable.
      - id: num_tagged_fields
        type: unsigned_varint
        if: api_version >= 1
      - id: tagged_fields
        type: tagged_field
        repeat: expr
        repeat-expr: num_tagged_fields.value
        if: api_version >= 1
  op_data:
    params:
      - id: api_version
        type: s2
    seq:
      - id: key
        -orig-id: Key
        type: kafka_string(api_version >= 1)
        doc: The quota configuration key.
      - id: value
        -orig-id: Value
        type: f8
        doc: The value to set, otherwise ignored if the value is to be removed.
      - id: remove
        -orig-id: Remove
        type: u1
        doc: Whether the quota configuration value should be removed, otherwise set. Boolean.
      - id: num_tagged_fields
        type: unsigned_varint
        if: api_version >= 1
      - id: tagged_fields
        type: tagged_field
        repeat: expr
        repeat-expr: num_tagged_fields.value
        if: api_version >= 1
