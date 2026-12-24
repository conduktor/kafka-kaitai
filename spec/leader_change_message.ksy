# Generated from Apache Kafka 4.4.0, LeaderChangeMessage.json. DO NOT EDIT.
meta:
  id: leader_change_message
  title: Kafka LeaderChangeMessage
  license: Apache-2.0
  ks-version: "0.11"
  imports:
    - array_length
    - tagged_field
    - unsigned_varint
  endian: be
doc: |-
  Valid versions: 0-1.
  Flexible versions: 0+.

  Version 1 adds VoterDirectoryId (KIP-853)
params:
  - id: api_version
    type: s2
seq:
  - id: version
    -orig-id: Version
    type: s2
    doc: The version of the leader change message.
  - id: leader_id
    -orig-id: LeaderId
    -entity-type: brokerId
    type: s4
    doc: The ID of the newly elected leader.
  - id: num_voters
    type: array_length(true)
  - id: voters
    -orig-id: Voters
    type: voter(api_version)
    repeat: expr
    repeat-expr: num_voters.value
    doc: The set of voters in the quorum for this epoch.
  - id: num_granting_voters
    type: array_length(true)
  - id: granting_voters
    -orig-id: GrantingVoters
    type: voter(api_version)
    repeat: expr
    repeat-expr: num_granting_voters.value
    doc: The voters who voted for the leader at the time of election.
  - id: num_tagged_fields
    type: unsigned_varint
  - id: tagged_fields
    type: tagged_field
    repeat: expr
    repeat-expr: num_tagged_fields.value
types:
  voter:
    params:
      - id: api_version
        type: s2
    seq:
      - id: voter_id
        -orig-id: VoterId
        type: s4
        doc: The ID of the voter.
      - id: voter_directory_id
        -orig-id: VoterDirectoryId
        size: 16
        if: api_version >= 1
        doc: The directory id of the voter. UUID.
      - id: num_tagged_fields
        type: unsigned_varint
      - id: tagged_fields
        type: tagged_field
        repeat: expr
        repeat-expr: num_tagged_fields.value
