# Generated from Apache Kafka 4.4.0, UpdateFeaturesRequest.json. DO NOT EDIT.
meta:
  id: update_features_request
  title: Kafka UpdateFeaturesRequest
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

  Version 1 adds validate only field.

  Version 2 changes the response to not return feature level results.
params:
  - id: api_version
    type: s2
seq:
  - id: timeout_ms
    -orig-id: timeoutMs
    -default: "60000"
    type: s4
    doc: How long to wait in milliseconds before timing out the request.
  - id: num_feature_updates
    type: array_length(true)
  - id: feature_updates
    -orig-id: FeatureUpdates
    type: feature_update_key(api_version)
    repeat: expr
    repeat-expr: num_feature_updates.value
    doc: The list of updates to finalized features.
  - id: validate_only
    -orig-id: ValidateOnly
    -default: "false"
    type: u1
    if: api_version >= 1
    doc: True if we should validate the request, but not perform the upgrade or downgrade. Boolean.
  - id: num_tagged_fields
    type: unsigned_varint
  - id: tagged_fields
    type: tagged_field
    repeat: expr
    repeat-expr: num_tagged_fields.value
types:
  feature_update_key:
    params:
      - id: api_version
        type: s2
    seq:
      - id: feature
        -orig-id: Feature
        type: kafka_string(true)
        doc: The name of the finalized feature to be updated.
      - id: max_version_level
        -orig-id: MaxVersionLevel
        type: s2
        doc: The new maximum version level for the finalized feature. A value >= 1 is valid. A value < 1, is special, and can be used to request the deletion of the finalized feature.
      - id: allow_downgrade
        -orig-id: AllowDowngrade
        type: u1
        if: api_version <= 0
        doc: DEPRECATED in version 1 (see DowngradeType). When set to true, the finalized feature version level is allowed to be downgraded/deleted. The downgrade request will fail if the new maximum version level is a value that's not lower than the existing maximum finalized version level. Boolean.
      - id: upgrade_type
        -orig-id: UpgradeType
        -default: "1"
        type: s1
        if: api_version >= 1
        doc: 'Determine which type of upgrade will be performed: 1 will perform an upgrade only (default), 2 is safe downgrades only (lossless), 3 is unsafe downgrades (lossy).'
      - id: num_tagged_fields
        type: unsigned_varint
      - id: tagged_fields
        type: tagged_field
        repeat: expr
        repeat-expr: num_tagged_fields.value
