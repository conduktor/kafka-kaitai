# Generated from Apache Kafka 4.4.0, DescribeLogDirsRequest.json. DO NOT EDIT.
meta:
  id: describe_log_dirs_request
  title: Kafka DescribeLogDirsRequest
  license: Apache-2.0
  ks-version: "0.11"
  imports:
    - array_length
    - kafka_string
    - tagged_field
    - unsigned_varint
  endian: be
doc: |-
  Valid versions: 1-5.
  Flexible versions: 2+.

  Version 0 was removed in Apache Kafka 4.0, Version 1 is the new baseline.
  Version 1 is the same as version 0.
  Version 2 is the first flexible version.
  Version 3 is the same as version 2 (new field in response).
  Version 4 is the same as version 2 (new fields in response).
  Version 5 is the same as version 2 (new fields in response).
params:
  - id: api_version
    type: s2
seq:
  - id: num_topics
    type: array_length(api_version >= 2)
  - id: topics
    -orig-id: Topics
    type: describable_log_dir_topic(api_version)
    repeat: expr
    repeat-expr: num_topics.value
    if: num_topics.value >= 0
    doc: Each topic that we want to describe log directories for, or null for all topics. Nullable.
  - id: num_tagged_fields
    type: unsigned_varint
    if: api_version >= 2
  - id: tagged_fields
    type: tagged_field
    repeat: expr
    repeat-expr: num_tagged_fields.value
    if: api_version >= 2
types:
  describable_log_dir_topic:
    params:
      - id: api_version
        type: s2
    seq:
      - id: topic
        -orig-id: Topic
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
