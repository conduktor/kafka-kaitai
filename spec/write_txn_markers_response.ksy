# Generated from Apache Kafka 4.4.0, WriteTxnMarkersResponse.json. DO NOT EDIT.
meta:
  id: write_txn_markers_response
  title: Kafka WriteTxnMarkersResponse
  license: Apache-2.0
  ks-version: "0.11"
  imports:
    - array_length
    - kafka_string
    - tagged_field
    - unsigned_varint
  endian: be
doc: |-
  Valid versions: 1-2.
  Flexible versions: 1+.
params:
  - id: api_version
    type: s2
seq:
  - id: num_markers
    type: array_length(true)
  - id: markers
    -orig-id: Markers
    type: writable_txn_marker_result
    repeat: expr
    repeat-expr: num_markers.value
    doc: The results for writing makers.
  - id: num_tagged_fields
    type: unsigned_varint
  - id: tagged_fields
    type: tagged_field
    repeat: expr
    repeat-expr: num_tagged_fields.value
types:
  writable_txn_marker_result:
    seq:
      - id: producer_id
        -orig-id: ProducerId
        -entity-type: producerId
        type: s8
        doc: The current producer ID in use by the transactional ID.
      - id: num_topics
        type: array_length(true)
      - id: topics
        -orig-id: Topics
        type: writable_txn_marker_topic_result
        repeat: expr
        repeat-expr: num_topics.value
        doc: The results by topic.
      - id: num_tagged_fields
        type: unsigned_varint
      - id: tagged_fields
        type: tagged_field
        repeat: expr
        repeat-expr: num_tagged_fields.value
  writable_txn_marker_topic_result:
    seq:
      - id: name
        -orig-id: Name
        -entity-type: topicName
        type: kafka_string(true)
        doc: The topic name.
      - id: num_partitions
        type: array_length(true)
      - id: partitions
        -orig-id: Partitions
        type: writable_txn_marker_partition_result
        repeat: expr
        repeat-expr: num_partitions.value
        doc: The results by partition.
      - id: num_tagged_fields
        type: unsigned_varint
      - id: tagged_fields
        type: tagged_field
        repeat: expr
        repeat-expr: num_tagged_fields.value
  writable_txn_marker_partition_result:
    seq:
      - id: partition_index
        -orig-id: PartitionIndex
        type: s4
        doc: The partition index.
      - id: error_code
        -orig-id: ErrorCode
        type: s2
        doc: The error code, or 0 if there was no error.
      - id: num_tagged_fields
        type: unsigned_varint
      - id: tagged_fields
        type: tagged_field
        repeat: expr
        repeat-expr: num_tagged_fields.value
