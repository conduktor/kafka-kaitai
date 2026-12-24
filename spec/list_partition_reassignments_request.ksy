# Generated from Apache Kafka 4.4.0, ListPartitionReassignmentsRequest.json. DO NOT EDIT.
meta:
  id: list_partition_reassignments_request
  title: Kafka ListPartitionReassignmentsRequest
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
  - id: timeout_ms
    -orig-id: TimeoutMs
    -default: "60000"
    type: s4
    doc: The time in ms to wait for the request to complete.
  - id: num_topics
    type: array_length(true)
  - id: topics
    -orig-id: Topics
    -default: "null"
    type: list_partition_reassignments_topics
    repeat: expr
    repeat-expr: num_topics.value
    if: num_topics.value >= 0
    doc: The topics to list partition reassignments for, or null to list everything. Nullable.
  - id: num_tagged_fields
    type: unsigned_varint
  - id: tagged_fields
    type: tagged_field
    repeat: expr
    repeat-expr: num_tagged_fields.value
types:
  list_partition_reassignments_topics:
    seq:
      - id: name
        -orig-id: Name
        -entity-type: topicName
        type: kafka_string(true)
        doc: The topic name.
      - id: num_partition_indexes
        type: array_length(true)
      - id: partition_indexes
        -orig-id: PartitionIndexes
        type: s4
        repeat: expr
        repeat-expr: num_partition_indexes.value
        doc: The partitions to list partition reassignments for.
      - id: num_tagged_fields
        type: unsigned_varint
      - id: tagged_fields
        type: tagged_field
        repeat: expr
        repeat-expr: num_tagged_fields.value
