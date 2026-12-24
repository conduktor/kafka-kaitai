# Generated from Apache Kafka 4.4.0, AlterConfigsResponse.json. DO NOT EDIT.
meta:
  id: alter_configs_response
  title: Kafka AlterConfigsResponse
  license: Apache-2.0
  ks-version: "0.11"
  imports:
    - array_length
    - kafka_string
    - tagged_field
    - unsigned_varint
  endian: be
doc: |-
  Valid versions: 0-2.
  Flexible versions: 2+.

  Starting in version 1, on quota violation brokers send out responses before throttling.
  Version 2 enables flexible versions.
params:
  - id: api_version
    type: s2
seq:
  - id: throttle_time_ms
    -orig-id: ThrottleTimeMs
    type: s4
    doc: Duration in milliseconds for which the request was throttled due to a quota violation, or zero if the request did not violate any quota.
  - id: num_responses
    type: array_length(api_version >= 2)
  - id: responses
    -orig-id: Responses
    type: alter_configs_resource_response(api_version)
    repeat: expr
    repeat-expr: num_responses.value
    doc: The responses for each resource.
  - id: num_tagged_fields
    type: unsigned_varint
    if: api_version >= 2
  - id: tagged_fields
    type: tagged_field
    repeat: expr
    repeat-expr: num_tagged_fields.value
    if: api_version >= 2
types:
  alter_configs_resource_response:
    params:
      - id: api_version
        type: s2
    seq:
      - id: error_code
        -orig-id: ErrorCode
        type: s2
        doc: The resource error code.
      - id: error_message
        -orig-id: ErrorMessage
        type: kafka_string(api_version >= 2)
        doc: The resource error message, or null if there was no error. Nullable.
      - id: resource_type
        -orig-id: ResourceType
        type: s1
        doc: The resource type.
      - id: resource_name
        -orig-id: ResourceName
        type: kafka_string(api_version >= 2)
        doc: The resource name.
      - id: num_tagged_fields
        type: unsigned_varint
        if: api_version >= 2
      - id: tagged_fields
        type: tagged_field
        repeat: expr
        repeat-expr: num_tagged_fields.value
        if: api_version >= 2
