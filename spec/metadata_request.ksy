# Generated from Apache Kafka 4.4.0, MetadataRequest.json. DO NOT EDIT.
meta:
  id: metadata_request
  title: Kafka MetadataRequest
  license: Apache-2.0
  ks-version: "0.11"
  imports:
    - array_length
    - kafka_string
    - tagged_field
    - unsigned_varint
  endian: be
doc: |-
  Valid versions: 0-13.
  Flexible versions: 9+.
params:
  - id: api_version
    type: s2
seq:
  - id: num_topics
    type: array_length(api_version >= 9)
  - id: topics
    -orig-id: Topics
    type: metadata_request_topic(api_version)
    repeat: expr
    repeat-expr: num_topics.value
    if: num_topics.value >= 0
    doc: The topics to fetch metadata for. Nullable in versions 1-13.
  - id: allow_auto_topic_creation
    -orig-id: AllowAutoTopicCreation
    -default: "true"
    type: u1
    if: api_version >= 4
    doc: If this is true, the broker may auto-create topics that we requested which do not already exist, if it is configured to do so. Boolean.
  - id: include_cluster_authorized_operations
    -orig-id: IncludeClusterAuthorizedOperations
    type: u1
    if: api_version >= 8 and api_version <= 10
    doc: Whether to include cluster authorized operations. Boolean.
  - id: include_topic_authorized_operations
    -orig-id: IncludeTopicAuthorizedOperations
    type: u1
    if: api_version >= 8
    doc: Whether to include topic authorized operations. Boolean.
  - id: num_tagged_fields
    type: unsigned_varint
    if: api_version >= 9
  - id: tagged_fields
    type: tagged_field
    repeat: expr
    repeat-expr: num_tagged_fields.value
    if: api_version >= 9
types:
  metadata_request_topic:
    params:
      - id: api_version
        type: s2
    seq:
      - id: topic_id
        -orig-id: TopicId
        size: 16
        if: api_version >= 10
        doc: The topic id. UUID.
      - id: name
        -orig-id: Name
        -entity-type: topicName
        type: kafka_string(api_version >= 9)
        doc: The topic name. Nullable in versions 10-13.
      - id: num_tagged_fields
        type: unsigned_varint
        if: api_version >= 9
      - id: tagged_fields
        type: tagged_field
        repeat: expr
        repeat-expr: num_tagged_fields.value
        if: api_version >= 9
