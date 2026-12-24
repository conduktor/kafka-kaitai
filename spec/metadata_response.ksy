# Generated from Apache Kafka 4.4.0, MetadataResponse.json. DO NOT EDIT.
meta:
  id: metadata_response
  title: Kafka MetadataResponse
  license: Apache-2.0
  ks-version: "0.11"
  imports:
    - array_length
    - kafka_string
    - tagged_field
    - unsigned_varint
  endian: be
doc: |-
  Valid versions: 0-13.
  Flexible versions: 9+.

  Version 1 adds fields for the rack of each broker, the controller id, and whether or not the topic is internal.

  Version 2 adds the cluster ID field.

  Version 3 adds the throttle time.

  Version 4 is the same as version 3.

  Version 5 adds a per-partition offline_replicas field. This field specifies
  the list of replicas that are offline.

  Starting in version 6, on quota violation, brokers send out responses before throttling.

  Version 7 adds the leader epoch to the partition metadata.

  Starting in version 8, brokers can send authorized operations for topic and cluster.

  Version 9 is the first flexible version.

  Version 10 adds topicId.

  Version 11 deprecates ClusterAuthorizedOperations. This is now exposed
  by the DescribeCluster API (KIP-700).
  Version 12 supports topicId.
  Version 13 supports top-level error code in the response.
params:
  - id: api_version
    type: s2
seq:
  - id: throttle_time_ms
    -orig-id: ThrottleTimeMs
    type: s4
    if: api_version >= 3
    doc: The duration in milliseconds for which the request was throttled due to a quota violation, or zero if the request did not violate any quota.
  - id: num_brokers
    type: array_length(api_version >= 9)
  - id: brokers
    -orig-id: Brokers
    type: metadata_response_broker(api_version)
    repeat: expr
    repeat-expr: num_brokers.value
    doc: A list of brokers present in the cluster.
  - id: cluster_id
    -orig-id: ClusterId
    -default: "null"
    type: kafka_string(api_version >= 9)
    if: api_version >= 2
    doc: The cluster ID that responding broker belongs to. Nullable.
  - id: controller_id
    -orig-id: ControllerId
    -default: "-1"
    -entity-type: brokerId
    type: s4
    if: api_version >= 1
    doc: The ID of the controller broker.
  - id: num_topics
    type: array_length(api_version >= 9)
  - id: topics
    -orig-id: Topics
    type: metadata_response_topic(api_version)
    repeat: expr
    repeat-expr: num_topics.value
    doc: Each topic in the response.
  - id: cluster_authorized_operations
    -orig-id: ClusterAuthorizedOperations
    -default: "-2147483648"
    type: s4
    if: api_version >= 8 and api_version <= 10
    doc: 32-bit bitfield to represent authorized operations for this cluster.
  - id: error_code
    -orig-id: ErrorCode
    type: s2
    if: api_version >= 13
    doc: The top-level error code, or 0 if there was no error.
  - id: num_tagged_fields
    type: unsigned_varint
    if: api_version >= 9
  - id: tagged_fields
    type: tagged_field
    repeat: expr
    repeat-expr: num_tagged_fields.value
    if: api_version >= 9
types:
  metadata_response_broker:
    params:
      - id: api_version
        type: s2
    seq:
      - id: node_id
        -orig-id: NodeId
        -entity-type: brokerId
        type: s4
        doc: The broker ID.
      - id: host
        -orig-id: Host
        type: kafka_string(api_version >= 9)
        doc: The broker hostname.
      - id: port
        -orig-id: Port
        type: s4
        doc: The broker port.
      - id: rack
        -orig-id: Rack
        -default: "null"
        type: kafka_string(api_version >= 9)
        if: api_version >= 1
        doc: The rack of the broker, or null if it has not been assigned to a rack. Nullable.
      - id: num_tagged_fields
        type: unsigned_varint
        if: api_version >= 9
      - id: tagged_fields
        type: tagged_field
        repeat: expr
        repeat-expr: num_tagged_fields.value
        if: api_version >= 9
  metadata_response_topic:
    params:
      - id: api_version
        type: s2
    seq:
      - id: error_code
        -orig-id: ErrorCode
        type: s2
        doc: The topic error, or 0 if there was no error.
      - id: name
        -orig-id: Name
        -entity-type: topicName
        type: kafka_string(api_version >= 9)
        doc: The topic name. Null for non-existing topics queried by ID. This is never null when ErrorCode is zero. One of Name and TopicId is always populated. Nullable in versions 12-13.
      - id: topic_id
        -orig-id: TopicId
        size: 16
        if: api_version >= 10
        doc: The topic id. Zero for non-existing topics queried by name. This is never zero when ErrorCode is zero. One of Name and TopicId is always populated. UUID.
      - id: is_internal
        -orig-id: IsInternal
        -default: "false"
        type: u1
        if: api_version >= 1
        doc: True if the topic is internal. Boolean.
      - id: num_partitions
        type: array_length(api_version >= 9)
      - id: partitions
        -orig-id: Partitions
        type: metadata_response_partition(api_version)
        repeat: expr
        repeat-expr: num_partitions.value
        doc: Each partition in the topic.
      - id: topic_authorized_operations
        -orig-id: TopicAuthorizedOperations
        -default: "-2147483648"
        type: s4
        if: api_version >= 8
        doc: 32-bit bitfield to represent authorized operations for this topic.
      - id: num_tagged_fields
        type: unsigned_varint
        if: api_version >= 9
      - id: tagged_fields
        type: tagged_field
        repeat: expr
        repeat-expr: num_tagged_fields.value
        if: api_version >= 9
  metadata_response_partition:
    params:
      - id: api_version
        type: s2
    seq:
      - id: error_code
        -orig-id: ErrorCode
        type: s2
        doc: The partition error, or 0 if there was no error.
      - id: partition_index
        -orig-id: PartitionIndex
        type: s4
        doc: The partition index.
      - id: leader_id
        -orig-id: LeaderId
        -entity-type: brokerId
        type: s4
        doc: The ID of the leader broker.
      - id: leader_epoch
        -orig-id: LeaderEpoch
        -default: "-1"
        type: s4
        if: api_version >= 7
        doc: The leader epoch of this partition.
      - id: num_replica_nodes
        type: array_length(api_version >= 9)
      - id: replica_nodes
        -orig-id: ReplicaNodes
        -entity-type: brokerId
        type: s4
        repeat: expr
        repeat-expr: num_replica_nodes.value
        doc: The set of all nodes that host this partition.
      - id: num_isr_nodes
        type: array_length(api_version >= 9)
      - id: isr_nodes
        -orig-id: IsrNodes
        -entity-type: brokerId
        type: s4
        repeat: expr
        repeat-expr: num_isr_nodes.value
        doc: The set of nodes that are in sync with the leader for this partition.
      - id: num_offline_replicas
        type: array_length(api_version >= 9)
        if: api_version >= 5
      - id: offline_replicas
        -orig-id: OfflineReplicas
        -entity-type: brokerId
        type: s4
        repeat: expr
        repeat-expr: num_offline_replicas.value
        if: api_version >= 5
        doc: The set of offline replicas of this partition.
      - id: num_tagged_fields
        type: unsigned_varint
        if: api_version >= 9
      - id: tagged_fields
        type: tagged_field
        repeat: expr
        repeat-expr: num_tagged_fields.value
        if: api_version >= 9
