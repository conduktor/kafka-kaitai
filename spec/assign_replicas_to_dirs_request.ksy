# Generated from Apache Kafka 4.4.0, AssignReplicasToDirsRequest.json. DO NOT EDIT.
meta:
  id: assign_replicas_to_dirs_request
  title: Kafka AssignReplicasToDirsRequest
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
  - id: broker_id
    -orig-id: BrokerId
    -entity-type: brokerId
    type: s4
    doc: The ID of the requesting broker.
  - id: broker_epoch
    -orig-id: BrokerEpoch
    -default: "-1"
    type: s8
    doc: The epoch of the requesting broker.
  - id: num_directories
    type: array_length(true)
  - id: directories
    -orig-id: Directories
    type: directory_data
    repeat: expr
    repeat-expr: num_directories.value
    doc: The directories to which replicas should be assigned.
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
        doc: The topics assigned to the directory.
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
        doc: The partitions assigned to the directory.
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
      - id: num_tagged_fields
        type: unsigned_varint
      - id: tagged_fields
        type: tagged_field
        repeat: expr
        repeat-expr: num_tagged_fields.value
