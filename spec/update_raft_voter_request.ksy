# Generated from Apache Kafka 4.4.0, UpdateRaftVoterRequest.json. DO NOT EDIT.
meta:
  id: update_raft_voter_request
  title: Kafka UpdateRaftVoterRequest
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
  - id: cluster_id
    -orig-id: ClusterId
    type: kafka_string(true)
    doc: The cluster id. Nullable.
  - id: current_leader_epoch
    -orig-id: CurrentLeaderEpoch
    type: s4
    doc: The current leader epoch of the partition, -1 for unknown leader epoch.
  - id: voter_id
    -orig-id: VoterId
    type: s4
    doc: The replica id of the voter getting updated in the topic partition.
  - id: voter_directory_id
    -orig-id: VoterDirectoryId
    size: 16
    doc: The directory id of the voter getting updated in the topic partition. UUID.
  - id: num_listeners
    type: array_length(true)
  - id: listeners
    -orig-id: Listeners
    type: listener
    repeat: expr
    repeat-expr: num_listeners.value
    doc: The endpoint that can be used to communicate with the leader.
  - id: kraft_version_feature
    -orig-id: KRaftVersionFeature
    type: kraft_version_feature_struct
    doc: The range of versions of the protocol that the replica supports.
  - id: num_tagged_fields
    type: unsigned_varint
  - id: tagged_fields
    type: tagged_field
    repeat: expr
    repeat-expr: num_tagged_fields.value
types:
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
  kraft_version_feature_struct:
    seq:
      - id: min_supported_version
        -orig-id: MinSupportedVersion
        type: s2
        doc: The minimum supported KRaft protocol version.
      - id: max_supported_version
        -orig-id: MaxSupportedVersion
        type: s2
        doc: The maximum supported KRaft protocol version.
      - id: num_tagged_fields
        type: unsigned_varint
      - id: tagged_fields
        type: tagged_field
        repeat: expr
        repeat-expr: num_tagged_fields.value
