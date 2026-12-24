# Generated from Apache Kafka 4.4.0, DescribeConfigsResponse.json. DO NOT EDIT.
meta:
  id: describe_configs_response
  title: Kafka DescribeConfigsResponse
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
  Version 1 adds ConfigSource and the synonyms.
  Starting in version 2, on quota violation, brokers send out responses before throttling.
  Version 4 enables flexible versions.
params:
  - id: api_version
    type: s2
seq:
  - id: throttle_time_ms
    -orig-id: ThrottleTimeMs
    type: s4
    doc: The duration in milliseconds for which the request was throttled due to a quota violation, or zero if the request did not violate any quota.
  - id: num_results
    type: array_length(api_version >= 4)
  - id: results
    -orig-id: Results
    type: describe_configs_result(api_version)
    repeat: expr
    repeat-expr: num_results.value
    doc: The results for each resource.
  - id: num_tagged_fields
    type: unsigned_varint
    if: api_version >= 4
  - id: tagged_fields
    type: tagged_field
    repeat: expr
    repeat-expr: num_tagged_fields.value
    if: api_version >= 4
types:
  describe_configs_result:
    params:
      - id: api_version
        type: s2
    seq:
      - id: error_code
        -orig-id: ErrorCode
        type: s2
        doc: The error code, or 0 if we were able to successfully describe the configurations.
      - id: error_message
        -orig-id: ErrorMessage
        type: kafka_string(api_version >= 4)
        doc: The error message, or null if we were able to successfully describe the configurations. Nullable.
      - id: resource_type
        -orig-id: ResourceType
        type: s1
        doc: The resource type.
      - id: resource_name
        -orig-id: ResourceName
        type: kafka_string(api_version >= 4)
        doc: The resource name.
      - id: num_configs
        type: array_length(api_version >= 4)
      - id: configs
        -orig-id: Configs
        type: describe_configs_resource_result(api_version)
        repeat: expr
        repeat-expr: num_configs.value
        doc: Each listed configuration.
      - id: num_tagged_fields
        type: unsigned_varint
        if: api_version >= 4
      - id: tagged_fields
        type: tagged_field
        repeat: expr
        repeat-expr: num_tagged_fields.value
        if: api_version >= 4
  describe_configs_resource_result:
    params:
      - id: api_version
        type: s2
    seq:
      - id: name
        -orig-id: Name
        type: kafka_string(api_version >= 4)
        doc: The configuration name.
      - id: value
        -orig-id: Value
        type: kafka_string(api_version >= 4)
        doc: The configuration value. Nullable.
      - id: read_only
        -orig-id: ReadOnly
        type: u1
        doc: True if the configuration is read-only. Boolean.
      - id: config_source
        -orig-id: ConfigSource
        -default: "-1"
        type: s1
        doc: The configuration source.
      - id: is_sensitive
        -orig-id: IsSensitive
        type: u1
        doc: True if this configuration is sensitive. Boolean.
      - id: num_synonyms
        type: array_length(api_version >= 4)
      - id: synonyms
        -orig-id: Synonyms
        type: describe_configs_synonym(api_version)
        repeat: expr
        repeat-expr: num_synonyms.value
        doc: The synonyms for this configuration key.
      - id: config_type
        -orig-id: ConfigType
        -default: "0"
        type: s1
        if: api_version >= 3
        doc: The configuration data type. Type can be one of the following values - BOOLEAN, STRING, INT, SHORT, LONG, DOUBLE, LIST, CLASS, PASSWORD.
      - id: documentation
        -orig-id: Documentation
        type: kafka_string(api_version >= 4)
        if: api_version >= 3
        doc: The configuration documentation. Nullable.
      - id: num_tagged_fields
        type: unsigned_varint
        if: api_version >= 4
      - id: tagged_fields
        type: tagged_field
        repeat: expr
        repeat-expr: num_tagged_fields.value
        if: api_version >= 4
  describe_configs_synonym:
    params:
      - id: api_version
        type: s2
    seq:
      - id: name
        -orig-id: Name
        type: kafka_string(api_version >= 4)
        doc: The synonym name.
      - id: value
        -orig-id: Value
        type: kafka_string(api_version >= 4)
        doc: The synonym value. Nullable.
      - id: source
        -orig-id: Source
        type: s1
        doc: The synonym source.
      - id: num_tagged_fields
        type: unsigned_varint
        if: api_version >= 4
      - id: tagged_fields
        type: tagged_field
        repeat: expr
        repeat-expr: num_tagged_fields.value
        if: api_version >= 4
