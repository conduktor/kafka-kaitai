# Generated from Apache Kafka 4.4.0, OffsetDeleteResponse.json. DO NOT EDIT.
meta:
  id: offset_delete_response
  title: Kafka OffsetDeleteResponse
  license: Apache-2.0
  ks-version: "0.11"
  imports:
    - array_length
    - kafka_string
  endian: be
doc: |-
  Valid versions: 0.
  Flexible versions: none.
params:
  - id: api_version
    type: s2
seq:
  - id: error_code
    -orig-id: ErrorCode
    type: s2
    doc: The top-level error code, or 0 if there was no error.
  - id: throttle_time_ms
    -orig-id: ThrottleTimeMs
    type: s4
    doc: The duration in milliseconds for which the request was throttled due to a quota violation, or zero if the request did not violate any quota.
  - id: num_topics
    type: array_length(false)
  - id: topics
    -orig-id: Topics
    type: offset_delete_response_topic
    repeat: expr
    repeat-expr: num_topics.value
    doc: The responses for each topic.
types:
  offset_delete_response_topic:
    seq:
      - id: name
        -orig-id: Name
        -entity-type: topicName
        type: kafka_string(false)
        doc: The topic name.
      - id: num_partitions
        type: array_length(false)
      - id: partitions
        -orig-id: Partitions
        type: offset_delete_response_partition
        repeat: expr
        repeat-expr: num_partitions.value
        doc: The responses for each partition in the topic.
  offset_delete_response_partition:
    seq:
      - id: partition_index
        -orig-id: PartitionIndex
        type: s4
        doc: The partition index.
      - id: error_code
        -orig-id: ErrorCode
        type: s2
        doc: The error code, or 0 if there was no error.
