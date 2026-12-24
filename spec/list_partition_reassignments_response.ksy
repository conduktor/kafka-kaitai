# Generated from Apache Kafka 4.4.0, ListPartitionReassignmentsResponse.json. DO NOT EDIT.
meta:
  id: list_partition_reassignments_response
  title: Kafka ListPartitionReassignmentsResponse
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
  - id: throttle_time_ms
    -orig-id: ThrottleTimeMs
    type: s4
    doc: The duration in milliseconds for which the request was throttled due to a quota violation, or zero if the request did not violate any quota.
  - id: error_code
    -orig-id: ErrorCode
    type: s2
    doc: The top-level error code, or 0 if there was no error.
  - id: error_message
    -orig-id: ErrorMessage
    type: kafka_string(true)
    doc: The top-level error message, or null if there was no error. Nullable.
  - id: num_topics
    type: array_length(true)
  - id: topics
    -orig-id: Topics
    type: ongoing_topic_reassignment
    repeat: expr
    repeat-expr: num_topics.value
    doc: The ongoing reassignments for each topic.
  - id: num_tagged_fields
    type: unsigned_varint
  - id: tagged_fields
    type: tagged_field
    repeat: expr
    repeat-expr: num_tagged_fields.value
types:
  ongoing_topic_reassignment:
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
        type: ongoing_partition_reassignment
        repeat: expr
        repeat-expr: num_partitions.value
        doc: The ongoing reassignments for each partition.
      - id: num_tagged_fields
        type: unsigned_varint
      - id: tagged_fields
        type: tagged_field
        repeat: expr
        repeat-expr: num_tagged_fields.value
  ongoing_partition_reassignment:
    seq:
      - id: partition_index
        -orig-id: PartitionIndex
        type: s4
        doc: The index of the partition.
      - id: num_replicas
        type: array_length(true)
      - id: replicas
        -orig-id: Replicas
        -entity-type: brokerId
        type: s4
        repeat: expr
        repeat-expr: num_replicas.value
        doc: The current replica set.
      - id: num_adding_replicas
        type: array_length(true)
      - id: adding_replicas
        -orig-id: AddingReplicas
        -entity-type: brokerId
        type: s4
        repeat: expr
        repeat-expr: num_adding_replicas.value
        doc: The set of replicas we are currently adding.
      - id: num_removing_replicas
        type: array_length(true)
      - id: removing_replicas
        -orig-id: RemovingReplicas
        -entity-type: brokerId
        type: s4
        repeat: expr
        repeat-expr: num_removing_replicas.value
        doc: The set of replicas we are currently removing.
      - id: num_tagged_fields
        type: unsigned_varint
      - id: tagged_fields
        type: tagged_field
        repeat: expr
        repeat-expr: num_tagged_fields.value
