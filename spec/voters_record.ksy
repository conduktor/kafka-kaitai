# Generated from Apache Kafka 4.4.0, VotersRecord.json. DO NOT EDIT.
meta:
  id: voters_record
  title: Kafka VotersRecord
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
  - id: version
    -orig-id: Version
    type: s2
    doc: The version of the voters record.
  - id: num_voters
    type: array_length(true)
  - id: voters
    -orig-id: Voters
    type: voter
    repeat: expr
    repeat-expr: num_voters.value
    doc: The set of voters in the quorum for this epoch.
  - id: num_tagged_fields
    type: unsigned_varint
  - id: tagged_fields
    type: tagged_field
    repeat: expr
    repeat-expr: num_tagged_fields.value
types:
  voter:
    seq:
      - id: voter_id
        -orig-id: VoterId
        -entity-type: brokerId
        type: s4
        doc: The replica id of the voter in the topic partition.
      - id: voter_directory_id
        -orig-id: VoterDirectoryId
        size: 16
        doc: The directory id of the voter in the topic partition. UUID.
      - id: num_endpoints
        type: array_length(true)
      - id: endpoints
        -orig-id: Endpoints
        type: endpoint
        repeat: expr
        repeat-expr: num_endpoints.value
        doc: The endpoint that can be used to communicate with the voter.
      - id: kraft_version_feature
        -orig-id: KRaftVersionFeature
        type: kraft_version_feature
        doc: The range of versions of the protocol that the replica supports.
      - id: num_tagged_fields
        type: unsigned_varint
      - id: tagged_fields
        type: tagged_field
        repeat: expr
        repeat-expr: num_tagged_fields.value
  endpoint:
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
  kraft_version_feature:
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
