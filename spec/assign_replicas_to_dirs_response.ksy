# Generated from Apache Kafka 4.4.0, AssignReplicasToDirsResponse.json. DO NOT EDIT.
meta:
  id: assign_replicas_to_dirs_response
  title: Kafka AssignReplicasToDirsResponse
  license: Apache-2.0
  ks-version: "0.11"
  imports:
    - array_length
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
    doc: The top level response error code.
  - id: num_directories
    type: array_length(true)
  - id: directories
    -orig-id: Directories
    type: directory_data
    repeat: expr
    repeat-expr: num_directories.value
    doc: The list of directories and their assigned partitions.
  - id: num_tagged_fields
    type: unsigned_varint
  - id: tagged_fields
    type: tagged_field
    repeat: expr
    repeat-expr: num_tagged_fields.value
types:
  directory_data:
    seq:
      - id: id
        -orig-id: Id
        size: 16
        doc: The ID of the directory. UUID.
      - id: num_topics
        type: array_length(true)
      - id: topics
        -orig-id: Topics
        type: topic_data
        repeat: expr
        repeat-expr: num_topics.value
        doc: The list of topics and their assigned partitions.
      - id: num_tagged_fields
        type: unsigned_varint
      - id: tagged_fields
        type: tagged_field
        repeat: expr
        repeat-expr: num_tagged_fields.value
  topic_data:
    seq:
      - id: topic_id
        -orig-id: TopicId
        size: 16
        doc: The ID of the assigned topic. UUID.
      - id: num_partitions
        type: array_length(true)
      - id: partitions
        -orig-id: Partitions
        type: partition_data
        repeat: expr
        repeat-expr: num_partitions.value
        doc: The list of assigned partitions.
      - id: num_tagged_fields
        type: unsigned_varint
      - id: tagged_fields
        type: tagged_field
        repeat: expr
        repeat-expr: num_tagged_fields.value
  partition_data:
    seq:
      - id: partition_index
        -orig-id: PartitionIndex
        type: s4
        doc: The partition index.
      - id: error_code
        -orig-id: ErrorCode
        type: s2
        doc: The partition level error code.
      - id: num_tagged_fields
        type: unsigned_varint
      - id: tagged_fields
        type: tagged_field
        repeat: expr
        repeat-expr: num_tagged_fields.value
