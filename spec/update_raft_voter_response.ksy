# Generated from Apache Kafka 4.4.0, UpdateRaftVoterResponse.json. DO NOT EDIT.
meta:
  id: update_raft_voter_response
  title: Kafka UpdateRaftVoterResponse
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
  - id: throttle_time_ms
    -orig-id: ThrottleTimeMs
    type: s4
    doc: The duration in milliseconds for which the request was throttled due to a quota violation, or zero if the request did not violate any quota.
  - id: error_code
    -orig-id: ErrorCode
    type: s2
    doc: The error code, or 0 if there was no error.
  - id: num_tagged_fields
    type: unsigned_varint
  - id: tagged_fields
    type: update_raft_voter_response_tagged_field
    repeat: expr
    repeat-expr: num_tagged_fields.value
types:
  current_leader_struct:
    seq:
      - id: leader_id
        -orig-id: LeaderId
        -default: "-1"
        -entity-type: brokerId
        type: s4
        doc: The replica id of the current leader or -1 if the leader is unknown.
      - id: leader_epoch
        -orig-id: LeaderEpoch
        -default: "-1"
        type: s4
        doc: The latest known leader epoch.
      - id: host
        -orig-id: Host
        type: kafka_string(true)
        doc: The node's hostname.
      - id: port
        -orig-id: Port
        type: s4
        doc: The node's port.
      - id: num_tagged_fields
        type: unsigned_varint
      - id: tagged_fields
        type: tagged_field
        repeat: expr
        repeat-expr: num_tagged_fields.value
  update_raft_voter_response_tagged_field:
    seq:
      - id: tag
        type: unsigned_varint
      - id: len_data
        type: unsigned_varint
      - id: content
        type:
          switch-on: tag.value.as<s4>
          cases:
            0: update_raft_voter_response_current_leader_tag
        size: len_data.value
  update_raft_voter_response_current_leader_tag:
    seq:
      - id: current_leader
        -orig-id: CurrentLeader
        type: current_leader_struct
        doc: Details of the current Raft cluster leader.
