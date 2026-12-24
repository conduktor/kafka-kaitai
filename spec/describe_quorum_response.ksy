# Generated from Apache Kafka 4.4.0, DescribeQuorumResponse.json. DO NOT EDIT.
meta:
  id: describe_quorum_response
  title: Kafka DescribeQuorumResponse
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

  Version 1 adds LastFetchTimeStamp and LastCaughtUpTimestamp in ReplicaState (KIP-836).
  Version 2 adds ErrorMessage, Nodes, ErrorMessage in PartitionData, ReplicaDirectoryId in ReplicaState (KIP-853).
params:
  - id: api_version
    type: s2
seq:
  - id: error_code
    -orig-id: ErrorCode
    type: s2
    doc: The top level error code.
  - id: error_message
    -orig-id: ErrorMessage
    type: kafka_string(true)
    if: api_version >= 2
    doc: The error message, or null if there was no error. Nullable.
  - id: num_topics
    type: array_length(true)
  - id: topics
    -orig-id: Topics
    type: topic_data(api_version)
    repeat: expr
    repeat-expr: num_topics.value
    doc: The response from the describe quorum API.
  - id: num_nodes
    type: array_length(true)
    if: api_version >= 2
  - id: nodes
    -orig-id: Nodes
    type: node
    repeat: expr
    repeat-expr: num_nodes.value
    if: api_version >= 2
    doc: The nodes in the quorum.
  - id: num_tagged_fields
    type: unsigned_varint
  - id: tagged_fields
    type: tagged_field
    repeat: expr
    repeat-expr: num_tagged_fields.value
types:
  topic_data:
    params:
      - id: api_version
        type: s2
    seq:
      - id: topic_name
        -orig-id: TopicName
        -entity-type: topicName
        type: kafka_string(true)
        doc: The topic name.
      - id: num_partitions
        type: array_length(true)
      - id: partitions
        -orig-id: Partitions
        type: partition_data(api_version)
        repeat: expr
        repeat-expr: num_partitions.value
        doc: The partition data.
      - id: num_tagged_fields
        type: unsigned_varint
      - id: tagged_fields
        type: tagged_field
        repeat: expr
        repeat-expr: num_tagged_fields.value
  partition_data:
    params:
      - id: api_version
        type: s2
    seq:
      - id: partition_index
        -orig-id: PartitionIndex
        type: s4
        doc: The partition index.
      - id: error_code
        -orig-id: ErrorCode
        type: s2
        doc: The partition error code.
      - id: error_message
        -orig-id: ErrorMessage
        type: kafka_string(true)
        if: api_version >= 2
        doc: The error message, or null if there was no error. Nullable.
      - id: leader_id
        -orig-id: LeaderId
        -entity-type: brokerId
        type: s4
        doc: The ID of the current leader or -1 if the leader is unknown.
      - id: leader_epoch
        -orig-id: LeaderEpoch
        type: s4
        doc: The latest known leader epoch.
      - id: high_watermark
        -orig-id: HighWatermark
        type: s8
        doc: The high water mark.
      - id: num_current_voters
        type: array_length(true)
      - id: current_voters
        -orig-id: CurrentVoters
        type: replica_state(api_version)
        repeat: expr
        repeat-expr: num_current_voters.value
        doc: The current voters of the partition.
      - id: num_observers
        type: array_length(true)
      - id: observers
        -orig-id: Observers
        type: replica_state(api_version)
        repeat: expr
        repeat-expr: num_observers.value
        doc: The observers of the partition.
      - id: num_tagged_fields
        type: unsigned_varint
      - id: tagged_fields
        type: tagged_field
        repeat: expr
        repeat-expr: num_tagged_fields.value
  node:
    seq:
      - id: node_id
        -orig-id: NodeId
        -entity-type: brokerId
        type: s4
        doc: The ID of the associated node.
      - id: num_listeners
        type: array_length(true)
      - id: listeners
        -orig-id: Listeners
        type: listener
        repeat: expr
        repeat-expr: num_listeners.value
        doc: The listeners of this controller.
      - id: num_tagged_fields
        type: unsigned_varint
      - id: tagged_fields
        type: tagged_field
        repeat: expr
        repeat-expr: num_tagged_fields.value
  listener:
    seq:
      - id: name
        -orig-id: Name
        type: kafka_string(true)
        doc: The name of the endpoint.
      - id: host
        -orig-id: Host
        type: kafka_string(true)
        doc: The hostname.
      - id: port
        -orig-id: Port
        type: u2
        doc: The port.
      - id: num_tagged_fields
        type: unsigned_varint
      - id: tagged_fields
        type: tagged_field
        repeat: expr
        repeat-expr: num_tagged_fields.value
  replica_state:
    params:
      - id: api_version
        type: s2
    seq:
      - id: replica_id
        -orig-id: ReplicaId
        -entity-type: brokerId
        type: s4
        doc: The ID of the replica.
      - id: replica_directory_id
        -orig-id: ReplicaDirectoryId
        size: 16
        if: api_version >= 2
        doc: The replica directory ID of the replica. UUID.
      - id: log_end_offset
        -orig-id: LogEndOffset
        type: s8
        doc: The last known log end offset of the follower or -1 if it is unknown.
      - id: last_fetch_timestamp
        -orig-id: LastFetchTimestamp
        -default: "-1"
        type: s8
        if: api_version >= 1
        doc: The last known leader wall clock time time when a follower fetched from the leader. This is reported as -1 both for the current leader or if it is unknown for a voter.
      - id: last_caught_up_timestamp
        -orig-id: LastCaughtUpTimestamp
        -default: "-1"
        type: s8
        if: api_version >= 1
        doc: The leader wall clock append time of the offset for which the follower made the most recent fetch request. This is reported as the current time for the leader and -1 if unknown for a voter.
      - id: num_tagged_fields
        type: unsigned_varint
      - id: tagged_fields
        type: tagged_field
        repeat: expr
        repeat-expr: num_tagged_fields.value
