# Generated from Apache Kafka 4.4.0, CreatePartitionsResponse.json. DO NOT EDIT.
meta:
  id: create_partitions_response
  title: Kafka CreatePartitionsResponse
  license: Apache-2.0
  ks-version: "0.11"
  imports:
    - array_length
    - kafka_string
    - tagged_field
    - unsigned_varint
  endian: be
doc: |-
  Valid versions: 0-3.
  Flexible versions: 2+.

  Starting in version 1, on quota violation, brokers send out responses before throttling.

  Version 2 adds flexible version support

  Version 3 is identical to version 2 but may return a THROTTLING_QUOTA_EXCEEDED error
  in the response if the partitions creation is throttled (KIP-599).
params:
  - id: api_version
    type: s2
seq:
  - id: throttle_time_ms
    -orig-id: ThrottleTimeMs
    type: s4
    doc: The duration in milliseconds for which the request was throttled due to a quota violation, or zero if the request did not violate any quota.
  - id: num_results
    type: array_length(api_version >= 2)
  - id: results
    -orig-id: Results
    type: create_partitions_topic_result(api_version)
    repeat: expr
    repeat-expr: num_results.value
    doc: The partition creation results for each topic.
  - id: num_tagged_fields
    type: unsigned_varint
    if: api_version >= 2
  - id: tagged_fields
    type: tagged_field
    repeat: expr
    repeat-expr: num_tagged_fields.value
    if: api_version >= 2
types:
  create_partitions_topic_result:
    params:
      - id: api_version
        type: s2
    seq:
      - id: name
        -orig-id: Name
        -entity-type: topicName
        type: kafka_string(api_version >= 2)
        doc: The topic name.
      - id: error_code
        -orig-id: ErrorCode
        type: s2
        doc: The result error, or zero if there was no error.
      - id: error_message
        -orig-id: ErrorMessage
        -default: "null"
        type: kafka_string(api_version >= 2)
        doc: The result message, or null if there was no error. Nullable.
      - id: num_tagged_fields
        type: unsigned_varint
        if: api_version >= 2
      - id: tagged_fields
        type: tagged_field
        repeat: expr
        repeat-expr: num_tagged_fields.value
        if: api_version >= 2
