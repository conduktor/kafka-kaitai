# Generated from Apache Kafka 4.4.0, BeginQuorumEpochRequest.json. DO NOT EDIT.
meta:
  id: begin_quorum_epoch_request
  title: Kafka BeginQuorumEpochRequest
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

  Version 1 adds flexible versions, voter key and leader endpoints (KIP-853)
params:
  - id: api_version
    type: s2
seq:
  - id: cluster_id
    -orig-id: ClusterId
    -default: "null"
    type: kafka_string(api_version >= 1)
    doc: The cluster id. Nullable.
  - id: voter_id
    -orig-id: VoterId
    -default: "-1"
    -entity-type: brokerId
    type: s4
    if: api_version >= 1
    doc: The replica id of the voter receiving the request.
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
      - id: voter_directory_id
        -orig-id: VoterDirectoryId
        size: 16
        if: api_version >= 1
        doc: The directory id of the receiving replica. UUID.
      - id: leader_id
        -orig-id: LeaderId
        -entity-type: brokerId
        type: s4
        doc: The ID of the newly elected leader.
      - id: leader_epoch
        -orig-id: LeaderEpoch
        type: s4
        doc: The epoch of the newly elected leader.
      - id: num_tagged_fields
        type: unsigned_varint
        if: api_version >= 1
      - id: tagged_fields
        type: tagged_field
        repeat: expr
        repeat-expr: num_tagged_fields.value
        if: api_version >= 1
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
