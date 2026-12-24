# Generated from Apache Kafka 4.4.0, RemoveRaftVoterRequest.json. DO NOT EDIT.
meta:
  id: remove_raft_voter_request
  title: Kafka RemoveRaftVoterRequest
  license: Apache-2.0
  ks-version: "0.11"
  imports:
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
  - id: cluster_id
    -orig-id: ClusterId
    type: kafka_string(true)
    doc: The cluster id of the request. Nullable.
  - id: voter_id
    -orig-id: VoterId
    type: s4
    doc: The replica id of the voter getting removed from the topic partition.
  - id: voter_directory_id
    -orig-id: VoterDirectoryId
    size: 16
    doc: The directory id of the voter getting removed from the topic partition. UUID.
  - id: num_tagged_fields
    type: unsigned_varint
  - id: tagged_fields
    type: tagged_field
    repeat: expr
    repeat-expr: num_tagged_fields.value
