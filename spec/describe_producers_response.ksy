# Generated from Apache Kafka 4.4.0, DescribeProducersResponse.json. DO NOT EDIT.
meta:
  id: describe_producers_response
  title: Kafka DescribeProducersResponse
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
  - id: throttle_time_ms
    -orig-id: ThrottleTimeMs
    type: s4
    doc: The duration in milliseconds for which the request was throttled due to a quota violation, or zero if the request did not violate any quota.
  - id: num_topics
    type: array_length(true)
  - id: topics
    -orig-id: Topics
    type: topic_response
    repeat: expr
    repeat-expr: num_topics.value
    doc: Each topic in the response.
  - id: num_tagged_fields
    type: unsigned_varint
  - id: tagged_fields
    type: tagged_field
    repeat: expr
    repeat-expr: num_tagged_fields.value
types:
  topic_response:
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
        type: partition_response
        repeat: expr
        repeat-expr: num_partitions.value
        doc: Each partition in the response.
      - id: num_tagged_fields
        type: unsigned_varint
      - id: tagged_fields
        type: tagged_field
        repeat: expr
        repeat-expr: num_tagged_fields.value
  partition_response:
    seq:
      - id: partition_index
        -orig-id: PartitionIndex
        type: s4
        doc: The partition index.
      - id: error_code
        -orig-id: ErrorCode
        type: s2
        doc: The partition error code, or 0 if there was no error.
      - id: error_message
        -orig-id: ErrorMessage
        -default: "null"
        type: kafka_string(true)
        doc: The partition error message, which may be null if no additional details are available. Nullable.
      - id: num_active_producers
        type: array_length(true)
      - id: active_producers
        -orig-id: ActiveProducers
        type: producer_state
        repeat: expr
        repeat-expr: num_active_producers.value
        doc: The active producers for the partition.
      - id: num_tagged_fields
        type: unsigned_varint
      - id: tagged_fields
        type: tagged_field
        repeat: expr
        repeat-expr: num_tagged_fields.value
  producer_state:
    seq:
      - id: producer_id
        -orig-id: ProducerId
        -entity-type: producerId
        type: s8
        doc: The producer id.
      - id: producer_epoch
        -orig-id: ProducerEpoch
        type: s4
        doc: The producer epoch.
      - id: last_sequence
        -orig-id: LastSequence
        -default: "-1"
        type: s4
        doc: The last sequence number sent by the producer.
      - id: last_timestamp
        -orig-id: LastTimestamp
        -default: "-1"
        type: s8
        doc: The last timestamp sent by the producer.
      - id: coordinator_epoch
        -orig-id: CoordinatorEpoch
        type: s4
        doc: The current epoch of the producer group.
      - id: current_txn_start_offset
        -orig-id: CurrentTxnStartOffset
        -default: "-1"
        type: s8
        doc: The current transaction start offset of the producer.
      - id: num_tagged_fields
        type: unsigned_varint
      - id: tagged_fields
        type: tagged_field
        repeat: expr
        repeat-expr: num_tagged_fields.value
