# Generated from Apache Kafka 4.4.0, AlterReplicaLogDirsRequest.json. DO NOT EDIT.
meta:
  id: alter_replica_log_dirs_request
  title: Kafka AlterReplicaLogDirsRequest
  license: Apache-2.0
  ks-version: "0.11"
  imports:
    - array_length
    - kafka_string
    - tagged_field
    - unsigned_varint
  endian: be
doc: |-
  Valid versions: 1-2.
  Flexible versions: 2+.

  Version 0 was removed in Apache Kafka 4.0, Version 1 is the new baseline.

  Version 1 is the same as version 0.
  Version 2 enables flexible versions.
params:
  - id: api_version
    type: s2
seq:
  - id: num_dirs
    type: array_length(api_version >= 2)
  - id: dirs
    -orig-id: Dirs
    type: alter_replica_log_dir(api_version)
    repeat: expr
    repeat-expr: num_dirs.value
    doc: The alterations to make for each directory.
  - id: num_tagged_fields
    type: unsigned_varint
    if: api_version >= 2
  - id: tagged_fields
    type: tagged_field
    repeat: expr
    repeat-expr: num_tagged_fields.value
    if: api_version >= 2
types:
  alter_replica_log_dir:
    params:
      - id: api_version
        type: s2
    seq:
      - id: path
        -orig-id: Path
        type: kafka_string(api_version >= 2)
        doc: The absolute directory path.
      - id: num_topics
        type: array_length(api_version >= 2)
      - id: topics
        -orig-id: Topics
        type: alter_replica_log_dir_topic(api_version)
        repeat: expr
        repeat-expr: num_topics.value
        doc: The topics to add to the directory.
      - id: num_tagged_fields
        type: unsigned_varint
        if: api_version >= 2
      - id: tagged_fields
        type: tagged_field
        repeat: expr
        repeat-expr: num_tagged_fields.value
        if: api_version >= 2
  alter_replica_log_dir_topic:
    params:
      - id: api_version
        type: s2
    seq:
      - id: name
        -orig-id: Name
        -entity-type: topicName
        type: kafka_string(api_version >= 2)
        doc: The topic name.
      - id: num_partitions
        type: array_length(api_version >= 2)
      - id: partitions
        -orig-id: Partitions
        type: s4
        repeat: expr
        repeat-expr: num_partitions.value
        doc: The partition indexes.
      - id: num_tagged_fields
        type: unsigned_varint
        if: api_version >= 2
      - id: tagged_fields
        type: tagged_field
        repeat: expr
        repeat-expr: num_tagged_fields.value
        if: api_version >= 2
