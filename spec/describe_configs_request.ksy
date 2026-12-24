# Generated from Apache Kafka 4.4.0, DescribeConfigsRequest.json. DO NOT EDIT.
meta:
  id: describe_configs_request
  title: Kafka DescribeConfigsRequest
  license: Apache-2.0
  ks-version: "0.11"
  imports:
    - array_length
    - kafka_string
    - tagged_field
    - unsigned_varint
  endian: be
doc: |-
  Valid versions: 1-4.
  Flexible versions: 4+.

  Version 0 was removed in Apache Kafka 4.0, Version 1 is the new baseline.
  Version 1 adds IncludeSynonyms and removes IsDefault.
  Version 2 is the same as version 1.
  Version 4 enables flexible versions.
params:
  - id: api_version
    type: s2
seq:
  - id: num_resources
    type: array_length(api_version >= 4)
  - id: resources
    -orig-id: Resources
    type: describe_configs_resource(api_version)
    repeat: expr
    repeat-expr: num_resources.value
    doc: The resources whose configurations we want to describe.
  - id: include_synonyms
    -orig-id: IncludeSynonyms
    -default: "false"
    type: u1
    doc: True if we should include all synonyms. Boolean.
  - id: include_documentation
    -orig-id: IncludeDocumentation
    -default: "false"
    type: u1
    if: api_version >= 3
    doc: True if we should include configuration documentation. Boolean.
  - id: num_tagged_fields
    type: unsigned_varint
    if: api_version >= 4
  - id: tagged_fields
    type: tagged_field
    repeat: expr
    repeat-expr: num_tagged_fields.value
    if: api_version >= 4
types:
  describe_configs_resource:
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
        type: kafka_string(api_version >= 4)
        doc: The resource name.
      - id: num_configuration_keys
        type: array_length(api_version >= 4)
      - id: configuration_keys
        -orig-id: ConfigurationKeys
        type: kafka_string(api_version >= 4)
        repeat: expr
        repeat-expr: num_configuration_keys.value
        if: num_configuration_keys.value >= 0
        doc: The configuration keys to list, or null to list all configuration keys. Nullable.
      - id: num_tagged_fields
        type: unsigned_varint
        if: api_version >= 4
      - id: tagged_fields
        type: tagged_field
        repeat: expr
        repeat-expr: num_tagged_fields.value
        if: api_version >= 4
