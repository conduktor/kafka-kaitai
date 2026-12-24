# Generated from Apache Kafka 4.4.0, VoteResponse.json. DO NOT EDIT.
meta:
  id: vote_response
  title: Kafka VoteResponse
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

  Version 1 adds leader endpoint (KIP-853)
  Version 2 handles PreVote requests
params:
  - id: api_version
    type: s2
seq:
  - id: error_code
    -orig-id: ErrorCode
    type: s2
    doc: The top level error code.
  - id: num_topics
    type: array_length(true)
  - id: topics
    -orig-id: Topics
    type: topic_data
    repeat: expr
    repeat-expr: num_topics.value
    doc: The results for each topic.
  - id: num_tagged_fields
    type: unsigned_varint
  - id: tagged_fields
    type: vote_response_tagged_field
    repeat: expr
    repeat-expr: num_tagged_fields.value
types:
  topic_data:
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
        type: partition_data
        repeat: expr
        repeat-expr: num_partitions.value
        doc: The results for each partition.
      - id: num_tagged_fields
        type: unsigned_varint
      - id: tagged_fields
        type: tagged_field
        repeat: expr
        repeat-expr: num_tagged_fields.value
  partition_data:
    seq:
      - id: partition_index
        -orig-id: PartitionIndex
        type: s4
        doc: The partition index.
      - id: error_code
        -orig-id: ErrorCode
        type: s2
        doc: The partition level error code.
      - id: leader_id
        -orig-id: LeaderId
        -entity-type: brokerId
        type: s4
        doc: The ID of the current leader or -1 if the leader is unknown.
      - id: leader_epoch
        -orig-id: LeaderEpoch
        type: s4
        doc: The latest known leader epoch.
      - id: vote_granted
        -orig-id: VoteGranted
        type: u1
        doc: True if the vote was granted and false otherwise. Boolean.
      - id: num_tagged_fields
        type: unsigned_varint
      - id: tagged_fields
        type: tagged_field
        repeat: expr
        repeat-expr: num_tagged_fields.value
  node_endpoint:
    seq:
      - id: node_id
        -orig-id: NodeId
        -entity-type: brokerId
        type: s4
        doc: The ID of the associated node.
      - id: host
        -orig-id: Host
        type: kafka_string(true)
        doc: The node's hostname.
      - id: port
        -orig-id: Port
        type: u2
        doc: The node's port.
      - id: num_tagged_fields
        type: unsigned_varint
      - id: tagged_fields
        type: tagged_field
        repeat: expr
        repeat-expr: num_tagged_fields.value
  vote_response_tagged_field:
    seq:
      - id: tag
        type: unsigned_varint
      - id: len_data
        type: unsigned_varint
      - id: content
        type:
          switch-on: tag.value.as<s4>
          cases:
            0: vote_response_node_endpoints_tag
        size: len_data.value
  vote_response_node_endpoints_tag:
    seq:
      - id: num_node_endpoints
        type: array_length(true)
      - id: node_endpoints
        -orig-id: NodeEndpoints
        type: node_endpoint
        repeat: expr
        repeat-expr: num_node_endpoints.value
        doc: Endpoints for all current-leaders enumerated in PartitionData.
