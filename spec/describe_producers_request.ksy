# Generated from Apache Kafka 4.4.0, DescribeProducersRequest.json. DO NOT EDIT.
meta:
  id: describe_producers_request
  title: Kafka DescribeProducersRequest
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
  - id: num_topics
    type: array_length(true)
  - id: topics
    -orig-id: Topics
    type: topic_request
    repeat: expr
    repeat-expr: num_topics.value
    doc: The topics to list producers for.
  - id: num_tagged_fields
    type: unsigned_varint
  - id: tagged_fields
    type: tagged_field
    repeat: expr
    repeat-expr: num_tagged_fields.value
types:
  topic_request:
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
        doc: The indexes of the partitions to list producers for.
      - id: num_tagged_fields
        type: unsigned_varint
      - id: tagged_fields
        type: tagged_field
        repeat: expr
        repeat-expr: num_tagged_fields.value
