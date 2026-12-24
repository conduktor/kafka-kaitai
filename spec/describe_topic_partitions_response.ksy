# Generated from Apache Kafka 4.4.0, DescribeTopicPartitionsResponse.json. DO NOT EDIT.
meta:
  id: describe_topic_partitions_response
  title: Kafka DescribeTopicPartitionsResponse
  license: Apache-2.0
  ks-version: "0.11"
  imports:
    - array_length
    - kafka_string
    - tagged_field
    - unsigned_varint
  endian: be
doc: |-
  Valid versions: 0.
  Flexible versions: 0+.
params:
  - id: api_version
    type: s2
seq:
  - id: throttle_time_ms
    -orig-id: ThrottleTimeMs
    type: s4
    doc: The duration in milliseconds for which the request was throttled due to a quota violation, or zero if the request did not violate any quota.
  - id: num_topics
    type: array_length(true)
  - id: topics
    -orig-id: Topics
    type: describe_topic_partitions_response_topic
    repeat: expr
    repeat-expr: num_topics.value
    doc: Each topic in the response.
  - id: next_cursor_presence
    type: s1
    doc: Negative when next_cursor is null.
  - id: next_cursor
    -orig-id: NextCursor
    -default: "null"
    type: cursor
    if: next_cursor_presence >= 0
    doc: The next topic and partition index to fetch details for. Nullable.
  - id: num_tagged_fields
    type: unsigned_varint
  - id: tagged_fields
    type: tagged_field
    repeat: expr
    repeat-expr: num_tagged_fields.value
types:
  describe_topic_partitions_response_topic:
    seq:
      - id: error_code
        -orig-id: ErrorCode
        type: s2
        doc: The topic error, or 0 if there was no error.
      - id: name
        -orig-id: Name
        -entity-type: topicName
        type: kafka_string(true)
        doc: The topic name. Nullable.
      - id: topic_id
        -orig-id: TopicId
        size: 16
        doc: The topic id. UUID.
      - id: is_internal
        -orig-id: IsInternal
        -default: "false"
        type: u1
        doc: True if the topic is internal. Boolean.
      - id: num_partitions
        type: array_length(true)
      - id: partitions
        -orig-id: Partitions
        type: describe_topic_partitions_response_partition
        repeat: expr
        repeat-expr: num_partitions.value
        doc: Each partition in the topic.
      - id: topic_authorized_operations
        -orig-id: TopicAuthorizedOperations
        -default: "-2147483648"
        type: s4
        doc: 32-bit bitfield to represent authorized operations for this topic.
      - id: num_tagged_fields
        type: unsigned_varint
      - id: tagged_fields
        type: tagged_field
        repeat: expr
        repeat-expr: num_tagged_fields.value
  describe_topic_partitions_response_partition:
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
        doc: The leader epoch of this partition.
      - id: num_replica_nodes
        type: array_length(true)
      - id: replica_nodes
        -orig-id: ReplicaNodes
        -entity-type: brokerId
        type: s4
        repeat: expr
        repeat-expr: num_replica_nodes.value
        doc: The set of all nodes that host this partition.
      - id: num_isr_nodes
        type: array_length(true)
      - id: isr_nodes
        -orig-id: IsrNodes
        -entity-type: brokerId
        type: s4
        repeat: expr
        repeat-expr: num_isr_nodes.value
        doc: The set of nodes that are in sync with the leader for this partition.
      - id: num_eligible_leader_replicas
        type: array_length(true)
      - id: eligible_leader_replicas
        -orig-id: EligibleLeaderReplicas
        -default: "null"
        -entity-type: brokerId
        type: s4
        repeat: expr
        repeat-expr: num_eligible_leader_replicas.value
        if: num_eligible_leader_replicas.value >= 0
        doc: The new eligible leader replicas otherwise. Nullable.
      - id: num_last_known_elr
        type: array_length(true)
      - id: last_known_elr
        -orig-id: LastKnownElr
        -default: "null"
        -entity-type: brokerId
        type: s4
        repeat: expr
        repeat-expr: num_last_known_elr.value
        if: num_last_known_elr.value >= 0
        doc: The last known ELR. Nullable.
      - id: num_offline_replicas
        type: array_length(true)
      - id: offline_replicas
        -orig-id: OfflineReplicas
        -entity-type: brokerId
        type: s4
        repeat: expr
        repeat-expr: num_offline_replicas.value
        doc: The set of offline replicas of this partition.
      - id: num_tagged_fields
        type: unsigned_varint
      - id: tagged_fields
        type: tagged_field
        repeat: expr
        repeat-expr: num_tagged_fields.value
  cursor:
    seq:
      - id: topic_name
        -orig-id: TopicName
        -entity-type: topicName
        type: kafka_string(true)
        doc: The name for the first topic to process.
      - id: partition_index
        -orig-id: PartitionIndex
        type: s4
        doc: The partition index to start with.
      - id: num_tagged_fields
        type: unsigned_varint
      - id: tagged_fields
        type: tagged_field
        repeat: expr
        repeat-expr: num_tagged_fields.value
