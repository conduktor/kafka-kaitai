# Generated from Apache Kafka 4.4.0, EndQuorumEpochRequest.json. DO NOT EDIT.
meta:
  id: end_quorum_epoch_request
  title: Kafka EndQuorumEpochRequest
  license: Apache-2.0
  ks-version: "0.11"
  imports:
    - array_length
    - kafka_string
    - tagged_field
    - unsigned_varint
  endian: be
doc: |-
  Valid versions: 0-1.
  Flexible versions: 1+.

  Version 1 adds flexible versions, replaces preferred successors with preferred candidates
  and adds leader endpoints (KIP-853)
params:
  - id: api_version
    type: s2
seq:
  - id: cluster_id
    -orig-id: ClusterId
    -default: "null"
    type: kafka_string(api_version >= 1)
    doc: The cluster id. Nullable.
  - id: num_topics
    type: array_length(api_version >= 1)
  - id: topics
    -orig-id: Topics
    type: topic_data(api_version)
    repeat: expr
    repeat-expr: num_topics.value
    doc: The topics.
  - id: num_leader_endpoints
    type: array_length(true)
    if: api_version >= 1
  - id: leader_endpoints
    -orig-id: LeaderEndpoints
    type: leader_endpoint
    repeat: expr
    repeat-expr: num_leader_endpoints.value
    if: api_version >= 1
    doc: Endpoints for the leader.
  - id: num_tagged_fields
    type: unsigned_varint
    if: api_version >= 1
  - id: tagged_fields
    type: tagged_field
    repeat: expr
    repeat-expr: num_tagged_fields.value
    if: api_version >= 1
types:
  topic_data:
    params:
      - id: api_version
        type: s2
    seq:
      - id: topic_name
        -orig-id: TopicName
        -entity-type: topicName
        type: kafka_string(api_version >= 1)
        doc: The topic name.
      - id: num_partitions
        type: array_length(api_version >= 1)
      - id: partitions
        -orig-id: Partitions
        type: partition_data(api_version)
        repeat: expr
        repeat-expr: num_partitions.value
        doc: The partitions.
      - id: num_tagged_fields
        type: unsigned_varint
        if: api_version >= 1
      - id: tagged_fields
        type: tagged_field
        repeat: expr
        repeat-expr: num_tagged_fields.value
        if: api_version >= 1
  partition_data:
    params:
      - id: api_version
        type: s2
    seq:
      - id: partition_index
        -orig-id: PartitionIndex
        type: s4
        doc: The partition index.
      - id: leader_id
        -orig-id: LeaderId
        -entity-type: brokerId
        type: s4
        doc: The current leader ID that is resigning.
      - id: leader_epoch
        -orig-id: LeaderEpoch
        type: s4
        doc: The current epoch.
      - id: num_preferred_successors
        type: array_length(false)
        if: api_version <= 0
      - id: preferred_successors
        -orig-id: PreferredSuccessors
        type: s4
        repeat: expr
        repeat-expr: num_preferred_successors.value
        if: api_version <= 0
        doc: A sorted list of preferred successors to start the election.
      - id: num_preferred_candidates
        type: array_length(true)
        if: api_version >= 1
      - id: preferred_candidates
        -orig-id: PreferredCandidates
        type: replica_info
        repeat: expr
        repeat-expr: num_preferred_candidates.value
        if: api_version >= 1
        doc: A sorted list of preferred candidates to start the election.
      - id: num_tagged_fields
        type: unsigned_varint
        if: api_version >= 1
      - id: tagged_fields
        type: tagged_field
        repeat: expr
        repeat-expr: num_tagged_fields.value
        if: api_version >= 1
  replica_info:
    seq:
      - id: candidate_id
        -orig-id: CandidateId
        -entity-type: brokerId
        type: s4
        doc: The ID of the candidate replica.
      - id: candidate_directory_id
        -orig-id: CandidateDirectoryId
        size: 16
        doc: The directory ID of the candidate replica. UUID.
      - id: num_tagged_fields
        type: unsigned_varint
      - id: tagged_fields
        type: tagged_field
        repeat: expr
        repeat-expr: num_tagged_fields.value
  leader_endpoint:
    seq:
      - id: name
        -orig-id: Name
        type: kafka_string(true)
        doc: The name of the endpoint.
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
