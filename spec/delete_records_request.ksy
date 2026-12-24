# Generated from Apache Kafka 4.4.0, DeleteRecordsRequest.json. DO NOT EDIT.
meta:
  id: delete_records_request
  title: Kafka DeleteRecordsRequest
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

  Version 1 is the same as version 0.
  Version 2 is the first flexible version.
params:
  - id: api_version
    type: s2
seq:
  - id: num_topics
    type: array_length(api_version >= 2)
  - id: topics
    -orig-id: Topics
    type: delete_records_topic(api_version)
    repeat: expr
    repeat-expr: num_topics.value
    doc: Each topic that we want to delete records from.
  - id: timeout_ms
    -orig-id: TimeoutMs
    type: s4
    doc: How long to wait for the deletion to complete, in milliseconds.
  - id: num_tagged_fields
    type: unsigned_varint
    if: api_version >= 2
  - id: tagged_fields
    type: tagged_field
    repeat: expr
    repeat-expr: num_tagged_fields.value
    if: api_version >= 2
types:
  delete_records_topic:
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
        type: delete_records_partition(api_version)
        repeat: expr
        repeat-expr: num_partitions.value
        doc: Each partition that we want to delete records from.
      - id: num_tagged_fields
        type: unsigned_varint
        if: api_version >= 2
      - id: tagged_fields
        type: tagged_field
        repeat: expr
        repeat-expr: num_tagged_fields.value
        if: api_version >= 2
  delete_records_partition:
    params:
      - id: api_version
        type: s2
    seq:
      - id: partition_index
        -orig-id: PartitionIndex
        type: s4
        doc: The partition index.
      - id: offset
        -orig-id: Offset
        type: s8
        doc: The deletion offset. -1 means that records should be truncated to the high watermark.
      - id: num_tagged_fields
        type: unsigned_varint
        if: api_version >= 2
      - id: tagged_fields
        type: tagged_field
        repeat: expr
        repeat-expr: num_tagged_fields.value
        if: api_version >= 2
