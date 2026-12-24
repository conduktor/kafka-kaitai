# Generated from Apache Kafka 4.4.0, ElectLeadersResponse.json. DO NOT EDIT.
meta:
  id: elect_leaders_response
  title: Kafka ElectLeadersResponse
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
  Flexible versions: 2+.

  Version 1 adds a top-level error code.

  Version 2 is the first flexible version.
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
    if: api_version >= 1
    doc: The top level response error code.
  - id: num_replica_election_results
    type: array_length(api_version >= 2)
  - id: replica_election_results
    -orig-id: ReplicaElectionResults
    type: replica_election_result(api_version)
    repeat: expr
    repeat-expr: num_replica_election_results.value
    doc: The election results, or an empty array if the requester did not have permission and the request asks for all partitions.
  - id: num_tagged_fields
    type: unsigned_varint
    if: api_version >= 2
  - id: tagged_fields
    type: tagged_field
    repeat: expr
    repeat-expr: num_tagged_fields.value
    if: api_version >= 2
types:
  replica_election_result:
    params:
      - id: api_version
        type: s2
    seq:
      - id: topic
        -orig-id: Topic
        -entity-type: topicName
        type: kafka_string(api_version >= 2)
        doc: The topic name.
      - id: num_partition_result
        type: array_length(api_version >= 2)
      - id: partition_result
        -orig-id: PartitionResult
        type: partition_result(api_version)
        repeat: expr
        repeat-expr: num_partition_result.value
        doc: The results for each partition.
      - id: num_tagged_fields
        type: unsigned_varint
        if: api_version >= 2
      - id: tagged_fields
        type: tagged_field
        repeat: expr
        repeat-expr: num_tagged_fields.value
        if: api_version >= 2
  partition_result:
    params:
      - id: api_version
        type: s2
    seq:
      - id: partition_id
        -orig-id: PartitionId
        type: s4
        doc: The partition id.
      - id: error_code
        -orig-id: ErrorCode
        type: s2
        doc: The result error, or zero if there was no error.
      - id: error_message
        -orig-id: ErrorMessage
        type: kafka_string(api_version >= 2)
        doc: The result message, or null if there was no error. Nullable.
      - id: num_tagged_fields
        type: unsigned_varint
        if: api_version >= 2
      - id: tagged_fields
        type: tagged_field
        repeat: expr
        repeat-expr: num_tagged_fields.value
        if: api_version >= 2
