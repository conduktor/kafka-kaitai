# Generated from Apache Kafka 4.4.0, ListConfigResourcesRequest.json. DO NOT EDIT.
meta:
  id: list_config_resources_request
  title: Kafka ListConfigResourcesRequest
  license: Apache-2.0
  ks-version: "0.11"
  imports:
    - array_length
    - tagged_field
    - unsigned_varint
  endian: be
doc: |-
  Valid versions: 0-1.
  Flexible versions: 0+.

  Version 0 is used as ListClientMetricsResourcesRequest which only lists client metrics resources.
  Version 1 adds ResourceTypes field (KIP-1142). If there is no specified ResourceTypes, it should return all configuration resources.
params:
  - id: api_version
    type: s2
seq:
  - id: num_resource_types
    type: array_length(true)
    if: api_version >= 1
  - id: resource_types
    -orig-id: ResourceTypes
    type: s1
    repeat: expr
    repeat-expr: num_resource_types.value
    if: api_version >= 1
    doc: The list of resource type. If the list is empty, it uses default supported config resource types.
  - id: num_tagged_fields
    type: unsigned_varint
  - id: tagged_fields
    type: tagged_field
    repeat: expr
    repeat-expr: num_tagged_fields.value
