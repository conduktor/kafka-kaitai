# Generated from Apache Kafka 4.4.0, WriteTxnMarkersRequest.json. DO NOT EDIT.
meta:
  id: write_txn_markers_request
  title: Kafka WriteTxnMarkersRequest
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

  Version 0 was removed in Apache Kafka 4.0, Version 1 is the new baseline.

  Version 1 enables flexible versions.
  Version 2 adds TransactionVersion field to the WritableTxnMarker (KIP-1228).
params:
  - id: api_version
    type: s2
seq:
  - id: num_markers
    type: array_length(true)
  - id: markers
    -orig-id: Markers
    type: writable_txn_marker(api_version)
    repeat: expr
    repeat-expr: num_markers.value
    doc: The transaction markers to be written.
  - id: num_tagged_fields
    type: unsigned_varint
  - id: tagged_fields
    type: tagged_field
    repeat: expr
    repeat-expr: num_tagged_fields.value
types:
  writable_txn_marker:
    params:
      - id: api_version
        type: s2
    seq:
      - id: producer_id
        -orig-id: ProducerId
        -entity-type: producerId
        type: s8
        doc: The current producer ID.
      - id: producer_epoch
        -orig-id: ProducerEpoch
        type: s2
        doc: The current epoch associated with the producer ID.
      - id: transaction_result
        -orig-id: TransactionResult
        type: u1
        doc: The result of the transaction to write to the partitions (false = ABORT, true = COMMIT). Boolean.
      - id: num_topics
        type: array_length(true)
      - id: topics
        -orig-id: Topics
        type: writable_txn_marker_topic
        repeat: expr
        repeat-expr: num_topics.value
        doc: Each topic that we want to write transaction marker(s) for.
      - id: coordinator_epoch
        -orig-id: CoordinatorEpoch
        type: s4
        doc: Epoch associated with the transaction state partition hosted by this transaction coordinator.
      - id: transaction_version
        -orig-id: TransactionVersion
        -default: "0"
        type: s1
        if: api_version >= 2
        doc: 'Transaction version of the marker. Ex: 0/1 = legacy (TV0/TV1), 2 = TV2 etc.'
      - id: num_tagged_fields
        type: unsigned_varint
      - id: tagged_fields
        type: tagged_field
        repeat: expr
        repeat-expr: num_tagged_fields.value
  writable_txn_marker_topic:
    seq:
      - id: name
        -orig-id: Name
        -entity-type: topicName
        type: kafka_string(true)
        doc: The topic name.
      - id: num_partition_indexes
        type: array_length(true)
      - id: partition_indexes
        -orig-id: PartitionIndexes
        type: s4
        repeat: expr
        repeat-expr: num_partition_indexes.value
        doc: The indexes of the partitions to write transaction markers for.
      - id: num_tagged_fields
        type: unsigned_varint
      - id: tagged_fields
        type: tagged_field
        repeat: expr
        repeat-expr: num_tagged_fields.value
