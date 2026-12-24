# Generated from Apache Kafka 4.4.0, IncrementalAlterConfigsRequest.json. DO NOT EDIT.
meta:
  id: incremental_alter_configs_request
  title: Kafka IncrementalAlterConfigsRequest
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

  Version 1 is the first flexible version.
params:
  - id: api_version
    type: s2
seq:
  - id: num_resources
    type: array_length(api_version >= 1)
  - id: resources
    -orig-id: Resources
    type: alter_configs_resource(api_version)
    repeat: expr
    repeat-expr: num_resources.value
    doc: The incremental updates for each resource.
  - id: validate_only
    -orig-id: ValidateOnly
    type: u1
    doc: True if we should validate the request, but not change the configurations. Boolean.
  - id: num_tagged_fields
    type: unsigned_varint
    if: api_version >= 1
  - id: tagged_fields
    type: tagged_field
    repeat: expr
    repeat-expr: num_tagged_fields.value
    if: api_version >= 1
types:
  alter_configs_resource:
    params:
      - id: api_version
        type: s2
    seq:
      - id: resource_type
        -orig-id: ResourceType
        type: s1
        doc: The resource type.
      - id: resource_name
        -orig-id: ResourceName
        type: kafka_string(api_version >= 1)
        doc: The resource name.
      - id: num_configs
        type: array_length(api_version >= 1)
      - id: configs
        -orig-id: Configs
        type: alterable_config(api_version)
        repeat: expr
        repeat-expr: num_configs.value
        doc: The configurations.
      - id: num_tagged_fields
        type: unsigned_varint
        if: api_version >= 1
      - id: tagged_fields
        type: tagged_field
        repeat: expr
        repeat-expr: num_tagged_fields.value
        if: api_version >= 1
  alterable_config:
    params:
      - id: api_version
        type: s2
    seq:
      - id: name
        -orig-id: Name
        type: kafka_string(api_version >= 1)
        doc: The configuration key name.
      - id: config_operation
        -orig-id: ConfigOperation
        type: s1
        doc: The type (Set, Delete, Append, Subtract) of operation.
      - id: value
        -orig-id: Value
        type: kafka_string(api_version >= 1)
        doc: The value to set for the configuration key. Nullable.
      - id: num_tagged_fields
        type: unsigned_varint
        if: api_version >= 1
      - id: tagged_fields
        type: tagged_field
        repeat: expr
        repeat-expr: num_tagged_fields.value
        if: api_version >= 1
