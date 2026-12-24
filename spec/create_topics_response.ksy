# Generated from Apache Kafka 4.4.0, CreateTopicsResponse.json. DO NOT EDIT.
meta:
  id: create_topics_response
  title: Kafka CreateTopicsResponse
  license: Apache-2.0
  ks-version: "0.11"
  imports:
    - array_length
    - kafka_string
    - tagged_field
    - unsigned_varint
  endian: be
doc: |-
  Valid versions: 2-7.
  Flexible versions: 5+.

  Versions 0-1 were removed in Apache Kafka 4.0, Version 2 is the new baseline.

  Version 1 adds a per-topic error message string.

  Version 2 adds the throttle time.

  Starting in version 3, on quota violation, brokers send out responses before throttling.

  Version 4 makes partitions/replicationFactor optional even when assignments are not present (KIP-464).

  Version 5 is the first flexible version.
  Version 5 also returns topic configs in the response (KIP-525).

  Version 6 is identical to version 5 but may return a THROTTLING_QUOTA_EXCEEDED error
  in the response if the topics creation is throttled (KIP-599).

  Version 7 returns the topic ID of the newly created topic if creation is successful.
params:
  - id: api_version
    type: s2
seq:
  - id: throttle_time_ms
    -orig-id: ThrottleTimeMs
    type: s4
    doc: The duration in milliseconds for which the request was throttled due to a quota violation, or zero if the request did not violate any quota.
  - id: num_topics
    type: array_length(api_version >= 5)
  - id: topics
    -orig-id: Topics
    type: creatable_topic_result(api_version)
    repeat: expr
    repeat-expr: num_topics.value
    doc: Results for each topic we tried to create.
  - id: num_tagged_fields
    type: unsigned_varint
    if: api_version >= 5
  - id: tagged_fields
    type: tagged_field
    repeat: expr
    repeat-expr: num_tagged_fields.value
    if: api_version >= 5
types:
  creatable_topic_result:
    params:
      - id: api_version
        type: s2
    seq:
      - id: name
        -orig-id: Name
        -entity-type: topicName
        type: kafka_string(api_version >= 5)
        doc: The topic name.
      - id: topic_id
        -orig-id: TopicId
        size: 16
        if: api_version >= 7
        doc: The unique topic ID. UUID.
      - id: error_code
        -orig-id: ErrorCode
        type: s2
        doc: The error code, or 0 if there was no error.
      - id: error_message
        -orig-id: ErrorMessage
        type: kafka_string(api_version >= 5)
        doc: The error message, or null if there was no error. Nullable.
      - id: num_partitions
        -orig-id: NumPartitions
        -default: "-1"
        type: s4
        if: api_version >= 5
        doc: Number of partitions of the topic.
      - id: replication_factor
        -orig-id: ReplicationFactor
        -default: "-1"
        type: s2
        if: api_version >= 5
        doc: Replication factor of the topic.
      - id: num_configs
        type: array_length(true)
        if: api_version >= 5
      - id: configs
        -orig-id: Configs
        type: creatable_topic_configs
        repeat: expr
        repeat-expr: num_configs.value
        if: 'api_version >= 5 ? num_configs.value >= 0 : false'
        doc: Configuration of the topic. Nullable.
      - id: num_tagged_fields
        type: unsigned_varint
        if: api_version >= 5
      - id: tagged_fields
        type: creatable_topic_result_tagged_field
        repeat: expr
        repeat-expr: num_tagged_fields.value
        if: api_version >= 5
  creatable_topic_configs:
    seq:
      - id: name
        -orig-id: Name
        type: kafka_string(true)
        doc: The configuration name.
      - id: value
        -orig-id: Value
        type: kafka_string(true)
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
      - id: num_tagged_fields
        type: unsigned_varint
      - id: tagged_fields
        type: tagged_field
        repeat: expr
        repeat-expr: num_tagged_fields.value
  creatable_topic_result_tagged_field:
    seq:
      - id: tag
        type: unsigned_varint
      - id: len_data
        type: unsigned_varint
      - id: content
        type:
          switch-on: tag.value.as<s4>
          cases:
            0: creatable_topic_result_topic_config_error_code_tag
        size: len_data.value
  creatable_topic_result_topic_config_error_code_tag:
    seq:
      - id: topic_config_error_code
        -orig-id: TopicConfigErrorCode
        type: s2
        doc: Optional topic config error returned if configs are not returned in the response.
