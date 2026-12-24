# Generated from Apache Kafka 4.4.0, ProduceResponse.json. DO NOT EDIT.
meta:
  id: produce_response
  title: Kafka ProduceResponse
  license: Apache-2.0
  ks-version: "0.11"
  imports:
    - array_length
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

  Version 1 added the throttle time.
  Version 2 added the log append time.

  Version 3 is the same as version 2.

  Version 4 added KAFKA_STORAGE_ERROR as a possible error code.

  Version 5 added LogStartOffset to filter out spurious OutOfOrderSequenceExceptions on the client.

  Version 8 added RecordErrors and ErrorMessage to include information about
  records that cause the whole batch to be dropped.  See KIP-467 for details.

  Version 9 enables flexible versions.

  Version 10 adds 'CurrentLeader' and 'NodeEndpoints' as tagged fields (KIP-951)

  Version 11 adds support for new error code TRANSACTION_ABORTABLE (KIP-890).

  Version 12 is the same as version 10 (KIP-890).
  Version 13 replaces topic names with topic IDs (KIP-516). May return UNKNOWN_TOPIC_ID error code.
params:
  - id: api_version
    type: s2
seq:
  - id: num_responses
    type: array_length(api_version >= 9)
  - id: responses
    -orig-id: Responses
    type: topic_produce_response(api_version)
    repeat: expr
    repeat-expr: num_responses.value
    doc: Each produce response.
  - id: throttle_time_ms
    -orig-id: ThrottleTimeMs
    -default: "0"
    type: s4
    doc: The duration in milliseconds for which the request was throttled due to a quota violation, or zero if the request did not violate any quota.
  - id: num_tagged_fields
    type: unsigned_varint
    if: api_version >= 9
  - id: tagged_fields
    type: produce_response_tagged_field
    repeat: expr
    repeat-expr: num_tagged_fields.value
    if: api_version >= 9
types:
  topic_produce_response:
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
      - id: num_partition_responses
        type: array_length(api_version >= 9)
      - id: partition_responses
        -orig-id: PartitionResponses
        type: partition_produce_response(api_version)
        repeat: expr
        repeat-expr: num_partition_responses.value
        doc: Each partition that we produced to within the topic.
      - id: num_tagged_fields
        type: unsigned_varint
        if: api_version >= 9
      - id: tagged_fields
        type: tagged_field
        repeat: expr
        repeat-expr: num_tagged_fields.value
        if: api_version >= 9
  partition_produce_response:
    params:
      - id: api_version
        type: s2
    seq:
      - id: index
        -orig-id: Index
        type: s4
        doc: The partition index.
      - id: error_code
        -orig-id: ErrorCode
        type: s2
        doc: The error code, or 0 if there was no error.
      - id: base_offset
        -orig-id: BaseOffset
        type: s8
        doc: The base offset.
      - id: log_append_time_ms
        -orig-id: LogAppendTimeMs
        -default: "-1"
        type: s8
        doc: The timestamp returned by broker after appending the messages. If CreateTime is used for the topic, the timestamp will be -1.  If LogAppendTime is used for the topic, the timestamp will be the broker local time when the messages are appended.
      - id: log_start_offset
        -orig-id: LogStartOffset
        -default: "-1"
        type: s8
        if: api_version >= 5
        doc: The log start offset.
      - id: num_record_errors
        type: array_length(api_version >= 9)
        if: api_version >= 8
      - id: record_errors
        -orig-id: RecordErrors
        type: batch_index_and_error_message(api_version)
        repeat: expr
        repeat-expr: num_record_errors.value
        if: api_version >= 8
        doc: The batch indices of records that caused the batch to be dropped.
      - id: error_message
        -orig-id: ErrorMessage
        -default: "null"
        type: kafka_string(api_version >= 9)
        if: api_version >= 8
        doc: The global error message summarizing the common root cause of the records that caused the batch to be dropped. Nullable.
      - id: num_tagged_fields
        type: unsigned_varint
        if: api_version >= 9
      - id: tagged_fields
        type: partition_produce_response_tagged_field
        repeat: expr
        repeat-expr: num_tagged_fields.value
        if: api_version >= 9
  batch_index_and_error_message:
    params:
      - id: api_version
        type: s2
    seq:
      - id: batch_index
        -orig-id: BatchIndex
        type: s4
        doc: The batch index of the record that caused the batch to be dropped.
      - id: batch_index_error_message
        -orig-id: BatchIndexErrorMessage
        -default: "null"
        type: kafka_string(api_version >= 9)
        doc: The error message of the record that caused the batch to be dropped. Nullable.
      - id: num_tagged_fields
        type: unsigned_varint
        if: api_version >= 9
      - id: tagged_fields
        type: tagged_field
        repeat: expr
        repeat-expr: num_tagged_fields.value
        if: api_version >= 9
  leader_id_and_epoch:
    seq:
      - id: leader_id
        -orig-id: LeaderId
        -default: "-1"
        -entity-type: brokerId
        type: s4
        doc: The ID of the current leader or -1 if the leader is unknown.
      - id: leader_epoch
        -orig-id: LeaderEpoch
        -default: "-1"
        type: s4
        doc: The latest known leader epoch.
      - id: num_tagged_fields
        type: unsigned_varint
      - id: tagged_fields
        type: tagged_field
        repeat: expr
        repeat-expr: num_tagged_fields.value
  partition_produce_response_tagged_field:
    seq:
      - id: tag
        type: unsigned_varint
      - id: len_data
        type: unsigned_varint
      - id: content
        type:
          switch-on: tag.value.as<s4>
          cases:
            0: partition_produce_response_current_leader_tag
        size: len_data.value
  partition_produce_response_current_leader_tag:
    seq:
      - id: current_leader
        -orig-id: CurrentLeader
        type: leader_id_and_epoch
        doc: The leader broker that the producer should use for future requests.
  node_endpoint:
    seq:
      - id: node_id
        -orig-id: NodeId
        -entity-type: brokerId
        type: s4
        doc: The ID of the associated node.
      - id: host
        -orig-id: Host
        type: kafka_string(true)
        doc: The node's hostname.
      - id: port
        -orig-id: Port
        type: s4
        doc: The node's port.
      - id: rack
        -orig-id: Rack
        -default: "null"
        type: kafka_string(true)
        doc: The rack of the node, or null if it has not been assigned to a rack. Nullable.
      - id: num_tagged_fields
        type: unsigned_varint
      - id: tagged_fields
        type: tagged_field
        repeat: expr
        repeat-expr: num_tagged_fields.value
  produce_response_tagged_field:
    seq:
      - id: tag
        type: unsigned_varint
      - id: len_data
        type: unsigned_varint
      - id: content
        type:
          switch-on: tag.value.as<s4>
          cases:
            0: produce_response_node_endpoints_tag
        size: len_data.value
  produce_response_node_endpoints_tag:
    seq:
      - id: num_node_endpoints
        type: array_length(true)
      - id: node_endpoints
        -orig-id: NodeEndpoints
        type: node_endpoint
        repeat: expr
        repeat-expr: num_node_endpoints.value
        doc: Endpoints for all current-leaders enumerated in PartitionProduceResponses, with errors NOT_LEADER_OR_FOLLOWER.
