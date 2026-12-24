# Generated from Apache Kafka 4.4.0, AlterClientQuotasResponse.json. DO NOT EDIT.
meta:
  id: alter_client_quotas_response
  title: Kafka AlterClientQuotasResponse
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
  - id: throttle_time_ms
    -orig-id: ThrottleTimeMs
    type: s4
    doc: The duration in milliseconds for which the request was throttled due to a quota violation, or zero if the request did not violate any quota.
  - id: num_entries
    type: array_length(api_version >= 1)
  - id: entries
    -orig-id: Entries
    type: entry_data(api_version)
    repeat: expr
    repeat-expr: num_entries.value
    doc: The quota configuration entries to alter.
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
      - id: error_code
        -orig-id: ErrorCode
        type: s2
        doc: The error code, or `0` if the quota alteration succeeded.
      - id: error_message
        -orig-id: ErrorMessage
        type: kafka_string(api_version >= 1)
        doc: The error message, or `null` if the quota alteration succeeded. Nullable.
      - id: num_entity
        type: array_length(api_version >= 1)
      - id: entity
        -orig-id: Entity
        type: entity_data(api_version)
        repeat: expr
        repeat-expr: num_entity.value
        doc: The quota entity to alter.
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
