# Generated from Apache Kafka 4.4.0, ProduceRequest.json. DO NOT EDIT.
meta:
  id: produce_request
  title: Kafka ProduceRequest
  license: Apache-2.0
  ks-version: "0.11"
  imports:
    - array_length
    - kafka_records
    - kafka_string
    - tagged_field
    - unsigned_varint
  endian: be
doc: |-
  Valid versions: 3-13.
  Flexible versions: 9+.

  Versions 0-2 were removed in Apache Kafka 4.0, version 3 is the new baseline. Due to a bug in librdkafka,
  these versions have to be included in the api versions response (see KAFKA-18659), but are rejected otherwise.
  See `ApiKeys.PRODUCE_API_VERSIONS_RESPONSE_MIN_VERSION` for more details.

  Version 1 and 2 are the same as version 0.

  Version 3 adds the transactional ID, which is used for authorization when attempting to write
  transactional data.  Version 3 also adds support for Kafka Message Format v2.

  Version 4 is the same as version 3, but the requester must be prepared to handle a
  KAFKA_STORAGE_ERROR.

  Version 5 and 6 are the same as version 3.

  Starting in version 7, records can be produced using ZStandard compression.  See KIP-110.

  Starting in Version 8, response has RecordErrors and ErrorMessage. See KIP-467.

  Version 9 enables flexible versions.

  Version 10 is the same as version 9 (KIP-951).

  Version 11 adds support for new error code TRANSACTION_ABORTABLE (KIP-890).

  Version 12 is the same as version 11 (KIP-890). Note when produce requests are used in transaction, if
  transaction V2 (KIP_890 part 2) is enabled, the produce request will also include the function for a
  AddPartitionsToTxn call. If V2 is disabled, the client can't use produce request version higher than 11 within
  a transaction.
  Version 13 replaces topic names with topic IDs (KIP-516). May return UNKNOWN_TOPIC_ID error code.
params:
  - id: api_version
    type: s2
seq:
  - id: transactional_id
    -orig-id: TransactionalId
    -default: "null"
    -entity-type: transactionalId
    type: kafka_string(api_version >= 9)
    doc: The transactional ID, or null if the producer is not transactional. Nullable.
  - id: acks
    -orig-id: Acks
    type: s2
    doc: 'The number of acknowledgments the producer requires the leader to have received before considering a request complete. Allowed values: 0 for no acknowledgments, 1 for only the leader and -1 for the full ISR.'
  - id: timeout_ms
    -orig-id: TimeoutMs
    type: s4
    doc: The timeout to await a response in milliseconds.
  - id: num_topic_data
    type: array_length(api_version >= 9)
  - id: topic_data
    -orig-id: TopicData
    type: topic_produce_data(api_version)
    repeat: expr
    repeat-expr: num_topic_data.value
    doc: Each topic to produce to.
  - id: num_tagged_fields
    type: unsigned_varint
    if: api_version >= 9
  - id: tagged_fields
    type: tagged_field
    repeat: expr
    repeat-expr: num_tagged_fields.value
    if: api_version >= 9
types:
  topic_produce_data:
    params:
      - id: api_version
        type: s2
    seq:
      - id: name
        -orig-id: Name
        -entity-type: topicName
        type: kafka_string(api_version >= 9)
        if: api_version <= 12
        doc: The topic name.
      - id: topic_id
        -orig-id: TopicId
        size: 16
        if: api_version >= 13
        doc: The unique topic ID UUID.
      - id: num_partition_data
        type: array_length(api_version >= 9)
      - id: partition_data
        -orig-id: PartitionData
        type: partition_produce_data(api_version)
        repeat: expr
        repeat-expr: num_partition_data.value
        doc: Each partition to produce to.
      - id: num_tagged_fields
        type: unsigned_varint
        if: api_version >= 9
      - id: tagged_fields
        type: tagged_field
        repeat: expr
        repeat-expr: num_tagged_fields.value
        if: api_version >= 9
  partition_produce_data:
    params:
      - id: api_version
        type: s2
    seq:
      - id: index
        -orig-id: Index
        type: s4
        doc: The partition index.
      - id: records
        -orig-id: Records
        type: kafka_records(api_version >= 9)
        doc: The record data to be produced. Nullable.
      - id: num_tagged_fields
        type: unsigned_varint
        if: api_version >= 9
      - id: tagged_fields
        type: tagged_field
        repeat: expr
        repeat-expr: num_tagged_fields.value
        if: api_version >= 9
