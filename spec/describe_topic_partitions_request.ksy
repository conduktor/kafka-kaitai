# Generated from Apache Kafka 4.4.0, DescribeTopicPartitionsRequest.json. DO NOT EDIT.
meta:
  id: describe_topic_partitions_request
  title: Kafka DescribeTopicPartitionsRequest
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
    doc: The topics to fetch details for.
  - id: response_partition_limit
    -orig-id: ResponsePartitionLimit
    -default: "2000"
    type: s4
    doc: The maximum number of partitions included in the response.
  - id: cursor_presence
    type: s1
    doc: Negative when cursor is null.
  - id: cursor
    -orig-id: Cursor
    -default: "null"
    type: cursor_struct
    if: cursor_presence >= 0
    doc: The first topic and partition index to fetch details for. Nullable.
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
      - id: num_tagged_fields
        type: unsigned_varint
      - id: tagged_fields
        type: tagged_field
        repeat: expr
        repeat-expr: num_tagged_fields.value
  cursor_struct:
    seq:
      - id: topic_name
        -orig-id: TopicName
        -entity-type: topicName
        type: kafka_string(true)
        doc: The name for the first topic to process.
      - id: partition_index
        -orig-id: PartitionIndex
        type: s4
        doc: The partition index to start with.
      - id: num_tagged_fields
        type: unsigned_varint
      - id: tagged_fields
        type: tagged_field
        repeat: expr
        repeat-expr: num_tagged_fields.value
