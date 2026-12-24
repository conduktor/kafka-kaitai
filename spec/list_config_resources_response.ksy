# Generated from Apache Kafka 4.4.0, ListConfigResourcesResponse.json. DO NOT EDIT.
meta:
  id: list_config_resources_response
  title: Kafka ListConfigResourcesResponse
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
  Flexible versions: 0+.

  Version 0 is used as ListClientMetricsResourcesResponse which returns all client metrics resources.
  Version 1 adds ResourceType to ConfigResources (KIP-1142).
params:
  - id: api_version
    type: s2
seq:
  - id: throttle_time_ms
    -orig-id: ThrottleTimeMs
    type: s4
    doc: The duration in milliseconds for which the request was throttled due to a quota violation, or zero if the request did not violate any quota.
  - id: error_code
    -orig-id: ErrorCode
    type: s2
    doc: The error code, or 0 if there was no error.
  - id: num_config_resources
    type: array_length(true)
  - id: config_resources
    -orig-id: ConfigResources
    type: config_resource(api_version)
    repeat: expr
    repeat-expr: num_config_resources.value
    doc: Each config resource in the response.
  - id: num_tagged_fields
    type: unsigned_varint
  - id: tagged_fields
    type: tagged_field
    repeat: expr
    repeat-expr: num_tagged_fields.value
types:
  config_resource:
    params:
      - id: api_version
        type: s2
    seq:
      - id: resource_name
        -orig-id: ResourceName
        type: kafka_string(true)
        doc: The resource name.
      - id: resource_type
        -orig-id: ResourceType
        -default: "16"
        type: s1
        if: api_version >= 1
        doc: The resource type.
      - id: num_tagged_fields
        type: unsigned_varint
      - id: tagged_fields
        type: tagged_field
        repeat: expr
        repeat-expr: num_tagged_fields.value
