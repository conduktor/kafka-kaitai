# Generated from Apache Kafka 4.4.0, DeleteShareGroupOffsetsRequest.json. DO NOT EDIT.
meta:
  id: delete_share_group_offsets_request
  title: Kafka DeleteShareGroupOffsetsRequest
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
  - id: group_id
    -orig-id: GroupId
    -entity-type: groupId
    type: kafka_string(true)
    doc: The group identifier.
  - id: num_topics
    type: array_length(true)
  - id: topics
    -orig-id: Topics
    type: delete_share_group_offsets_request_topic
    repeat: expr
    repeat-expr: num_topics.value
    doc: The topics to delete offsets for.
  - id: num_tagged_fields
    type: unsigned_varint
  - id: tagged_fields
    type: tagged_field
    repeat: expr
    repeat-expr: num_tagged_fields.value
types:
  delete_share_group_offsets_request_topic:
    seq:
      - id: topic_name
        -orig-id: TopicName
        -entity-type: topicName
        type: kafka_string(true)
        doc: The topic name.
      - id: num_tagged_fields
        type: unsigned_varint
      - id: tagged_fields
        type: tagged_field
        repeat: expr
        repeat-expr: num_tagged_fields.value
