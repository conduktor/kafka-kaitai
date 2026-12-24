# Generated from Apache Kafka 4.4.0, DeleteTopicsResponse.json. DO NOT EDIT.
meta:
  id: delete_topics_response
  title: Kafka DeleteTopicsResponse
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

  Version 1 adds the throttle time.

  Starting in version 2, on quota violation, brokers send out responses before throttling.

  Starting in version 3, a TOPIC_DELETION_DISABLED error code may be returned.

  Version 4 is the first flexible version.

  Version 5 adds ErrorMessage in the response and may return a THROTTLING_QUOTA_EXCEEDED error
  in the response if the topics deletion is throttled (KIP-599).

  Version 6 adds topic ID to responses. An UNSUPPORTED_VERSION error code will be returned when attempting to
  delete using topic IDs when IBP < 2.8. UNKNOWN_TOPIC_ID error code will be returned when IBP is at least 2.8, but
  the topic ID was not found.
params:
  - id: api_version
    type: s2
seq:
  - id: throttle_time_ms
    -orig-id: ThrottleTimeMs
    type: s4
    doc: The duration in milliseconds for which the request was throttled due to a quota violation, or zero if the request did not violate any quota.
  - id: num_responses
    type: array_length(api_version >= 4)
  - id: responses
    -orig-id: Responses
    type: deletable_topic_result(api_version)
    repeat: expr
    repeat-expr: num_responses.value
    doc: The results for each topic we tried to delete.
  - id: num_tagged_fields
    type: unsigned_varint
    if: api_version >= 4
  - id: tagged_fields
    type: tagged_field
    repeat: expr
    repeat-expr: num_tagged_fields.value
    if: api_version >= 4
types:
  deletable_topic_result:
    params:
      - id: api_version
        type: s2
    seq:
      - id: name
        -orig-id: Name
        -entity-type: topicName
        type: kafka_string(api_version >= 4)
        doc: The topic name. Nullable in versions 6.
      - id: topic_id
        -orig-id: TopicId
        size: 16
        if: api_version >= 6
        doc: The unique topic ID. UUID.
      - id: error_code
        -orig-id: ErrorCode
        type: s2
        doc: The deletion error, or 0 if the deletion succeeded.
      - id: error_message
        -orig-id: ErrorMessage
        -default: "null"
        type: kafka_string(true)
        if: api_version >= 5
        doc: The error message, or null if there was no error. Nullable.
      - id: num_tagged_fields
        type: unsigned_varint
        if: api_version >= 4
      - id: tagged_fields
        type: tagged_field
        repeat: expr
        repeat-expr: num_tagged_fields.value
        if: api_version >= 4
