# Generated from Apache Kafka 4.4.0, DeleteTopicsRequest.json. DO NOT EDIT.
meta:
  id: delete_topics_request
  title: Kafka DeleteTopicsRequest
  license: Apache-2.0
  ks-version: "0.11"
  imports:
    - array_length
    - kafka_string
    - tagged_field
    - unsigned_varint
  endian: be
doc: |-
  Valid versions: 1-6.
  Flexible versions: 4+.

  Version 0 was removed in Apache Kafka 4.0, Version 1 is the new baseline.
  Versions 0, 1, 2, and 3 are the same.

  Version 4 is the first flexible version.

  Version 5 adds ErrorMessage in the response and may return a THROTTLING_QUOTA_EXCEEDED error
  in the response if the topics deletion is throttled (KIP-599).

  Version 6 reorganizes topics, adds topic IDs and allows topic names to be null.
params:
  - id: api_version
    type: s2
seq:
  - id: num_topics
    type: array_length(true)
    if: api_version >= 6
  - id: topics
    -orig-id: Topics
    type: delete_topic_state
    repeat: expr
    repeat-expr: num_topics.value
    if: api_version >= 6
    doc: The name or topic ID of the topic.
  - id: num_topic_names
    type: array_length(api_version >= 4)
    if: api_version <= 5
  - id: topic_names
    -orig-id: TopicNames
    -entity-type: topicName
    type: kafka_string(api_version >= 4)
    repeat: expr
    repeat-expr: num_topic_names.value
    if: api_version <= 5
    doc: The names of the topics to delete.
  - id: timeout_ms
    -orig-id: TimeoutMs
    type: s4
    doc: The length of time in milliseconds to wait for the deletions to complete.
  - id: num_tagged_fields
    type: unsigned_varint
    if: api_version >= 4
  - id: tagged_fields
    type: tagged_field
    repeat: expr
    repeat-expr: num_tagged_fields.value
    if: api_version >= 4
types:
  delete_topic_state:
    seq:
      - id: name
        -orig-id: Name
        -default: "null"
        -entity-type: topicName
        type: kafka_string(true)
        doc: The topic name. Nullable.
      - id: topic_id
        -orig-id: TopicId
        size: 16
        doc: The unique topic ID. UUID.
      - id: num_tagged_fields
        type: unsigned_varint
      - id: tagged_fields
        type: tagged_field
        repeat: expr
        repeat-expr: num_tagged_fields.value
