# Generated from Apache Kafka 4.4.0, AlterPartitionReassignmentsResponse.json. DO NOT EDIT.
meta:
  id: alter_partition_reassignments_response
  title: Kafka AlterPartitionReassignmentsResponse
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

  Version 1 adds the ability to allow/disallow changing the replication factor as part of the request.
params:
  - id: api_version
    type: s2
seq:
  - id: throttle_time_ms
    -orig-id: ThrottleTimeMs
    type: s4
    doc: The duration in milliseconds for which the request was throttled due to a quota violation, or zero if the request did not violate any quota.
  - id: allow_replication_factor_change
    -orig-id: AllowReplicationFactorChange
    -default: "true"
    type: u1
    if: api_version >= 1
    doc: The option indicating whether changing the replication factor of any given partition as part of the request was allowed. Boolean.
  - id: error_code
    -orig-id: ErrorCode
    type: s2
    doc: The top-level error code, or 0 if there was no error.
  - id: error_message
    -orig-id: ErrorMessage
    type: kafka_string(true)
    doc: The top-level error message, or null if there was no error. Nullable.
  - id: num_responses
    type: array_length(true)
  - id: responses
    -orig-id: Responses
    type: reassignable_topic_response
    repeat: expr
    repeat-expr: num_responses.value
    doc: The responses to topics to reassign.
  - id: num_tagged_fields
    type: unsigned_varint
  - id: tagged_fields
    type: tagged_field
    repeat: expr
    repeat-expr: num_tagged_fields.value
types:
  reassignable_topic_response:
    seq:
      - id: name
        -orig-id: Name
        -entity-type: topicName
        type: kafka_string(true)
        doc: The topic name.
      - id: num_partitions
        type: array_length(true)
      - id: partitions
        -orig-id: Partitions
        type: reassignable_partition_response
        repeat: expr
        repeat-expr: num_partitions.value
        doc: The responses to partitions to reassign.
      - id: num_tagged_fields
        type: unsigned_varint
      - id: tagged_fields
        type: tagged_field
        repeat: expr
        repeat-expr: num_tagged_fields.value
  reassignable_partition_response:
    seq:
      - id: partition_index
        -orig-id: PartitionIndex
        type: s4
        doc: The partition index.
      - id: error_code
        -orig-id: ErrorCode
        type: s2
        doc: The error code for this partition, or 0 if there was no error.
      - id: error_message
        -orig-id: ErrorMessage
        type: kafka_string(true)
        doc: The error message for this partition, or null if there was no error. Nullable.
      - id: num_tagged_fields
        type: unsigned_varint
      - id: tagged_fields
        type: tagged_field
        repeat: expr
        repeat-expr: num_tagged_fields.value
