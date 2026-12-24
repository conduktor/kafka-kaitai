# Generated from Apache Kafka 4.4.0, DeleteRecordsResponse.json. DO NOT EDIT.
meta:
  id: delete_records_response
  title: Kafka DeleteRecordsResponse
  license: Apache-2.0
  ks-version: "0.11"
  imports:
    - array_length
    - kafka_string
    - tagged_field
    - unsigned_varint
  endian: be
doc: |-
  Valid versions: 0-2.
  Flexible versions: 2+.

  Starting in version 1, on quota violation, brokers send out responses before throttling.
  Version 2 is the first flexible version.
params:
  - id: api_version
    type: s2
seq:
  - id: throttle_time_ms
    -orig-id: ThrottleTimeMs
    type: s4
    doc: The duration in milliseconds for which the request was throttled due to a quota violation, or zero if the request did not violate any quota.
  - id: num_topics
    type: array_length(api_version >= 2)
  - id: topics
    -orig-id: Topics
    type: delete_records_topic_result(api_version)
    repeat: expr
    repeat-expr: num_topics.value
    doc: Each topic that we wanted to delete records from.
  - id: num_tagged_fields
    type: unsigned_varint
    if: api_version >= 2
  - id: tagged_fields
    type: tagged_field
    repeat: expr
    repeat-expr: num_tagged_fields.value
    if: api_version >= 2
types:
  delete_records_topic_result:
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
        type: delete_records_partition_result(api_version)
        repeat: expr
        repeat-expr: num_partitions.value
        doc: Each partition that we wanted to delete records from.
      - id: num_tagged_fields
        type: unsigned_varint
        if: api_version >= 2
      - id: tagged_fields
        type: tagged_field
        repeat: expr
        repeat-expr: num_tagged_fields.value
        if: api_version >= 2
  delete_records_partition_result:
    params:
      - id: api_version
        type: s2
    seq:
      - id: partition_index
        -orig-id: PartitionIndex
        type: s4
        doc: The partition index.
      - id: low_watermark
        -orig-id: LowWatermark
        type: s8
        doc: The partition low water mark.
      - id: error_code
        -orig-id: ErrorCode
        type: s2
        doc: The deletion error code, or 0 if the deletion succeeded.
      - id: num_tagged_fields
        type: unsigned_varint
        if: api_version >= 2
      - id: tagged_fields
        type: tagged_field
        repeat: expr
        repeat-expr: num_tagged_fields.value
        if: api_version >= 2
