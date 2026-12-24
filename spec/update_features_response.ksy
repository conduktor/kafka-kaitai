# Generated from Apache Kafka 4.4.0, UpdateFeaturesResponse.json. DO NOT EDIT.
meta:
  id: update_features_response
  title: Kafka UpdateFeaturesResponse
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
  Flexible versions: 0+.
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
    doc: The top-level error code, or `0` if there was no top-level error.
  - id: error_message
    -orig-id: ErrorMessage
    type: kafka_string(true)
    doc: The top-level error message, or `null` if there was no top-level error. Nullable.
  - id: num_results
    type: array_length(true)
    if: api_version <= 1
  - id: results
    -orig-id: Results
    type: updatable_feature_result
    repeat: expr
    repeat-expr: num_results.value
    if: api_version <= 1
    doc: Results for each feature update.
  - id: num_tagged_fields
    type: unsigned_varint
  - id: tagged_fields
    type: tagged_field
    repeat: expr
    repeat-expr: num_tagged_fields.value
types:
  updatable_feature_result:
    seq:
      - id: feature
        -orig-id: Feature
        type: kafka_string(true)
        doc: The name of the finalized feature.
      - id: error_code
        -orig-id: ErrorCode
        type: s2
        doc: The feature update error code or `0` if the feature update succeeded.
      - id: error_message
        -orig-id: ErrorMessage
        type: kafka_string(true)
        doc: The feature update error, or `null` if the feature update succeeded. Nullable.
      - id: num_tagged_fields
        type: unsigned_varint
      - id: tagged_fields
        type: tagged_field
        repeat: expr
        repeat-expr: num_tagged_fields.value
