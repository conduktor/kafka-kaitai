# Generated from Apache Kafka 4.4.0, ApiVersionsResponse.json. DO NOT EDIT.
meta:
  id: api_versions_response
  title: Kafka ApiVersionsResponse
  license: Apache-2.0
  ks-version: "0.11"
  imports:
    - array_length
    - kafka_string
    - tagged_field
    - unsigned_varint
  endian: be
doc: |-
  Valid versions: 0-5.
  Flexible versions: 3+.

  Version 1 adds throttle time to the response.

  Starting in version 2, on quota violation, brokers send out responses before throttling.

  Version 3 is the first flexible version. Tagged fields are only supported in the body but
  not in the header. The length of the header must not change in order to guarantee the
  backward compatibility.

  Starting from Apache Kafka 2.4 (KIP-511), ApiKeys field is populated with the supported
  versions of the ApiVersionsRequest when an UNSUPPORTED_VERSION error is returned.

  Version 4 fixes KAFKA-17011, which blocked SupportedFeatures.MinVersion from being 0.

  Version 5 introduces ClusterId and NodeId checking and REBOOTSTRAP_REQUIRED error (KIP-1242).
params:
  - id: api_version
    type: s2
seq:
  - id: error_code
    -orig-id: ErrorCode
    type: s2
    doc: The top-level error code.
  - id: num_api_keys
    type: array_length(api_version >= 3)
  - id: api_keys
    -orig-id: ApiKeys
    type: api_version_struct(api_version)
    repeat: expr
    repeat-expr: num_api_keys.value
    doc: The APIs supported by the broker.
  - id: throttle_time_ms
    -orig-id: ThrottleTimeMs
    type: s4
    if: api_version >= 1
    doc: The duration in milliseconds for which the request was throttled due to a quota violation, or zero if the request did not violate any quota.
  - id: num_tagged_fields
    type: unsigned_varint
    if: api_version >= 3
  - id: tagged_fields
    type: api_versions_response_tagged_field
    repeat: expr
    repeat-expr: num_tagged_fields.value
    if: api_version >= 3
types:
  api_version_struct:
    params:
      - id: api_version
        type: s2
    seq:
      - id: api_key
        -orig-id: ApiKey
        type: s2
        doc: The API index.
      - id: min_version
        -orig-id: MinVersion
        type: s2
        doc: The minimum supported version, inclusive.
      - id: max_version
        -orig-id: MaxVersion
        type: s2
        doc: The maximum supported version, inclusive.
      - id: num_tagged_fields
        type: unsigned_varint
        if: api_version >= 3
      - id: tagged_fields
        type: tagged_field
        repeat: expr
        repeat-expr: num_tagged_fields.value
        if: api_version >= 3
  supported_feature_key:
    seq:
      - id: name
        -orig-id: Name
        type: kafka_string(true)
        doc: The name of the feature.
      - id: min_version
        -orig-id: MinVersion
        type: s2
        doc: The minimum supported version for the feature.
      - id: max_version
        -orig-id: MaxVersion
        type: s2
        doc: The maximum supported version for the feature.
      - id: num_tagged_fields
        type: unsigned_varint
      - id: tagged_fields
        type: tagged_field
        repeat: expr
        repeat-expr: num_tagged_fields.value
  finalized_feature_key:
    seq:
      - id: name
        -orig-id: Name
        type: kafka_string(true)
        doc: The name of the feature.
      - id: max_version_level
        -orig-id: MaxVersionLevel
        type: s2
        doc: The cluster-wide finalized max version level for the feature.
      - id: min_version_level
        -orig-id: MinVersionLevel
        type: s2
        doc: The cluster-wide finalized min version level for the feature.
      - id: num_tagged_fields
        type: unsigned_varint
      - id: tagged_fields
        type: tagged_field
        repeat: expr
        repeat-expr: num_tagged_fields.value
  api_versions_response_tagged_field:
    seq:
      - id: tag
        type: unsigned_varint
      - id: len_data
        type: unsigned_varint
      - id: content
        type:
          switch-on: tag.value.as<s4>
          cases:
            0: api_versions_response_supported_features_tag
            1: api_versions_response_finalized_features_epoch_tag
            2: api_versions_response_finalized_features_tag
            3: api_versions_response_zk_migration_ready_tag
        size: len_data.value
  api_versions_response_supported_features_tag:
    seq:
      - id: num_supported_features
        type: array_length(true)
      - id: supported_features
        -orig-id: SupportedFeatures
        type: supported_feature_key
        repeat: expr
        repeat-expr: num_supported_features.value
        doc: 'Features supported by the broker. Note: in v0-v3, features with MinSupportedVersion = 0 are omitted.'
  api_versions_response_finalized_features_epoch_tag:
    seq:
      - id: finalized_features_epoch
        -orig-id: FinalizedFeaturesEpoch
        -default: "-1"
        type: s8
        doc: The monotonically increasing epoch for the finalized features information. Valid values are >= 0. A value of -1 is special and represents unknown epoch.
  api_versions_response_finalized_features_tag:
    seq:
      - id: num_finalized_features
        type: array_length(true)
      - id: finalized_features
        -orig-id: FinalizedFeatures
        type: finalized_feature_key
        repeat: expr
        repeat-expr: num_finalized_features.value
        doc: List of cluster-wide finalized features. The information is valid only if FinalizedFeaturesEpoch >= 0.
  api_versions_response_zk_migration_ready_tag:
    seq:
      - id: zk_migration_ready
        -orig-id: ZkMigrationReady
        -default: "false"
        type: u1
        doc: Set by a KRaft controller if the required configurations for ZK migration are present. Boolean.
