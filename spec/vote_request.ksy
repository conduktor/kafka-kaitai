# Generated from Apache Kafka 4.4.0, VoteRequest.json. DO NOT EDIT.
meta:
  id: vote_request
  title: Kafka VoteRequest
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

  Version 1 adds voter key and directory id (KIP-853)
  Version 2 adds PreVote field and renames candidate to replica
params:
  - id: api_version
    type: s2
seq:
  - id: cluster_id
    -orig-id: ClusterId
    -default: "null"
    type: kafka_string(true)
    doc: The cluster id. Nullable.
  - id: voter_id
    -orig-id: VoterId
    -default: "-1"
    -entity-type: brokerId
    type: s4
    if: api_version >= 1
    doc: The replica id of the voter receiving the request.
  - id: num_topics
    type: array_length(true)
  - id: topics
    -orig-id: Topics
    type: topic_data(api_version)
    repeat: expr
    repeat-expr: num_topics.value
    doc: The topic data.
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
      - id: replica_epoch
        -orig-id: ReplicaEpoch
        type: s4
        doc: The epoch of the voter sending the request
      - id: replica_id
        -orig-id: ReplicaId
        -entity-type: brokerId
        type: s4
        doc: The replica id of the voter sending the request
      - id: replica_directory_id
        -orig-id: ReplicaDirectoryId
        size: 16
        if: api_version >= 1
        doc: The directory id of the voter sending the request UUID.
      - id: voter_directory_id
        -orig-id: VoterDirectoryId
        size: 16
        if: api_version >= 1
        doc: The directory id of the voter receiving the request UUID.
      - id: last_offset_epoch
        -orig-id: LastOffsetEpoch
        type: s4
        doc: The epoch of the last record written to the metadata log.
      - id: last_offset
        -orig-id: LastOffset
        type: s8
        doc: The log end offset of the metadata log of the voter sending the request.
      - id: pre_vote
        -orig-id: PreVote
        type: u1
        if: api_version >= 2
        doc: Whether the request is a PreVote request (not persisted) or not. Boolean.
      - id: num_tagged_fields
        type: unsigned_varint
      - id: tagged_fields
        type: tagged_field
        repeat: expr
        repeat-expr: num_tagged_fields.value
