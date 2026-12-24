# Generated from Apache Kafka 4.4.0, AddRaftVoterRequest.json. DO NOT EDIT.
meta:
  id: add_raft_voter_request
  title: Kafka AddRaftVoterRequest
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
  Flexible versions: 0+.

  Version 1 adds the AckWhenCommitted field.
params:
  - id: api_version
    type: s2
seq:
  - id: cluster_id
    -orig-id: ClusterId
    type: kafka_string(true)
    doc: The cluster id. Nullable.
  - id: timeout_ms
    -orig-id: TimeoutMs
    type: s4
    doc: The maximum time to wait for the request to complete before returning.
  - id: voter_id
    -orig-id: VoterId
    type: s4
    doc: The replica id of the voter getting added to the topic partition.
  - id: voter_directory_id
    -orig-id: VoterDirectoryId
    size: 16
    doc: The directory id of the voter getting added to the topic partition. UUID.
  - id: num_listeners
    type: array_length(true)
  - id: listeners
    -orig-id: Listeners
    type: listener
    repeat: expr
    repeat-expr: num_listeners.value
    doc: The endpoints that can be used to communicate with the voter.
  - id: ack_when_committed
    -orig-id: AckWhenCommitted
    -default: "true"
    type: u1
    if: api_version >= 1
    doc: When true, return a response after the new voter set is committed. Otherwise, return after the leader writes the changes locally. Boolean.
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
