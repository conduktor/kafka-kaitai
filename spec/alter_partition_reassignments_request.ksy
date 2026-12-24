# Generated from Apache Kafka 4.4.0, AlterPartitionReassignmentsRequest.json. DO NOT EDIT.
meta:
  id: alter_partition_reassignments_request
  title: Kafka AlterPartitionReassignmentsRequest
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
  - id: timeout_ms
    -orig-id: TimeoutMs
    -default: "60000"
    type: s4
    doc: The time in ms to wait for the request to complete.
  - id: allow_replication_factor_change
    -orig-id: AllowReplicationFactorChange
    -default: "true"
    type: u1
    if: api_version >= 1
    doc: The option indicating whether changing the replication factor of any given partition as part of this request is a valid move. Boolean.
  - id: num_topics
    type: array_length(true)
  - id: topics
    -orig-id: Topics
    type: reassignable_topic
    repeat: expr
    repeat-expr: num_topics.value
    doc: The topics to reassign.
  - id: num_tagged_fields
    type: unsigned_varint
  - id: tagged_fields
    type: tagged_field
    repeat: expr
    repeat-expr: num_tagged_fields.value
types:
  reassignable_topic:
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
        type: reassignable_partition
        repeat: expr
        repeat-expr: num_partitions.value
        doc: The partitions to reassign.
      - id: num_tagged_fields
        type: unsigned_varint
      - id: tagged_fields
        type: tagged_field
        repeat: expr
        repeat-expr: num_tagged_fields.value
  reassignable_partition:
    seq:
      - id: partition_index
        -orig-id: PartitionIndex
        type: s4
        doc: The partition index.
      - id: num_replicas
        type: array_length(true)
      - id: replicas
        -orig-id: Replicas
        -default: "null"
        -entity-type: brokerId
        type: s4
        repeat: expr
        repeat-expr: num_replicas.value
        if: num_replicas.value >= 0
        doc: The replicas to place the partitions on, or null to cancel a pending reassignment for this partition. Nullable.
      - id: num_tagged_fields
        type: unsigned_varint
      - id: tagged_fields
        type: tagged_field
        repeat: expr
        repeat-expr: num_tagged_fields.value
