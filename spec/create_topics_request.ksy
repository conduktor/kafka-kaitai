# Generated from Apache Kafka 4.4.0, CreateTopicsRequest.json. DO NOT EDIT.
meta:
  id: create_topics_request
  title: Kafka CreateTopicsRequest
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

  Version 1 adds validateOnly.

  Version 4 makes partitions/replicationFactor optional even when assignments are not present (KIP-464)

  Version 5 is the first flexible version.
  Version 5 also returns topic configs in the response (KIP-525).

  Version 6 is identical to version 5 but may return a THROTTLING_QUOTA_EXCEEDED error
  in the response if the topics creation is throttled (KIP-599).

  Version 7 is the same as version 6.
params:
  - id: api_version
    type: s2
seq:
  - id: num_topics
    type: array_length(api_version >= 5)
  - id: topics
    -orig-id: Topics
    type: creatable_topic(api_version)
    repeat: expr
    repeat-expr: num_topics.value
    doc: The topics to create.
  - id: timeout_ms
    -orig-id: timeoutMs
    -default: "60000"
    type: s4
    doc: How long to wait in milliseconds before timing out the request.
  - id: validate_only
    -orig-id: validateOnly
    -default: "false"
    type: u1
    doc: If true, check that the topics can be created as specified, but don't create anything. Boolean.
  - id: num_tagged_fields
    type: unsigned_varint
    if: api_version >= 5
  - id: tagged_fields
    type: tagged_field
    repeat: expr
    repeat-expr: num_tagged_fields.value
    if: api_version >= 5
types:
  creatable_topic:
    params:
      - id: api_version
        type: s2
    seq:
      - id: name
        -orig-id: Name
        -entity-type: topicName
        type: kafka_string(api_version >= 5)
        doc: The topic name.
      - id: num_partitions
        -orig-id: NumPartitions
        type: s4
        doc: The number of partitions to create in the topic, or -1 if we are either specifying a manual partition assignment or using the default partitions.
      - id: replication_factor
        -orig-id: ReplicationFactor
        type: s2
        doc: The number of replicas to create for each partition in the topic, or -1 if we are either specifying a manual partition assignment or using the default replication factor.
      - id: num_assignments
        type: array_length(api_version >= 5)
      - id: assignments
        -orig-id: Assignments
        type: creatable_replica_assignment(api_version)
        repeat: expr
        repeat-expr: num_assignments.value
        doc: The manual partition assignment, or the empty array if we are using automatic assignment.
      - id: num_configs
        type: array_length(api_version >= 5)
      - id: configs
        -orig-id: Configs
        type: creatable_topic_config(api_version)
        repeat: expr
        repeat-expr: num_configs.value
        doc: The custom topic configurations to set.
      - id: num_tagged_fields
        type: unsigned_varint
        if: api_version >= 5
      - id: tagged_fields
        type: tagged_field
        repeat: expr
        repeat-expr: num_tagged_fields.value
        if: api_version >= 5
  creatable_replica_assignment:
    params:
      - id: api_version
        type: s2
    seq:
      - id: partition_index
        -orig-id: PartitionIndex
        type: s4
        doc: The partition index.
      - id: num_broker_ids
        type: array_length(api_version >= 5)
      - id: broker_ids
        -orig-id: BrokerIds
        -entity-type: brokerId
        type: s4
        repeat: expr
        repeat-expr: num_broker_ids.value
        doc: The brokers to place the partition on.
      - id: num_tagged_fields
        type: unsigned_varint
        if: api_version >= 5
      - id: tagged_fields
        type: tagged_field
        repeat: expr
        repeat-expr: num_tagged_fields.value
        if: api_version >= 5
  creatable_topic_config:
    params:
      - id: api_version
        type: s2
    seq:
      - id: name
        -orig-id: Name
        type: kafka_string(api_version >= 5)
        doc: The configuration name.
      - id: value
        -orig-id: Value
        type: kafka_string(api_version >= 5)
        doc: The configuration value. Nullable.
      - id: num_tagged_fields
        type: unsigned_varint
        if: api_version >= 5
      - id: tagged_fields
        type: tagged_field
        repeat: expr
        repeat-expr: num_tagged_fields.value
        if: api_version >= 5
