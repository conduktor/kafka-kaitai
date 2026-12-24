# Generated from Apache Kafka 4.4.0, ShareFetchResponse.json. DO NOT EDIT.
meta:
  id: share_fetch_response
  title: Kafka ShareFetchResponse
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
  Valid versions: 1-2.
  Flexible versions: 0+.

  Version 0 was used for early access of KIP-932 in Apache Kafka 4.0 but removed in Apache Kafka 4.1.

  Version 1 is the initial stable version (KIP-932).

  Version 2 introduces ShareAcquireMode and Renew acknowledgements (KIP-1206 and KIP-1222).
params:
  - id: api_version
    type: s2
seq:
  - id: throttle_time_ms
    -orig-id: ThrottleTimeMs
    type: s4
    doc: The duration in milliseconds for which the request was throttled due to a quota violation, or zero if the request did not violate any quota.
  - id: error_code
    -orig-id: ErrorCode
    type: s2
    doc: The top-level response error code.
  - id: error_message
    -orig-id: ErrorMessage
    -default: "null"
    type: kafka_string(true)
    doc: The top-level error message, or null if there was no error. Nullable.
  - id: acquisition_lock_timeout_ms
    -orig-id: AcquisitionLockTimeoutMs
    type: s4
    doc: The time in milliseconds for which the acquired records are locked.
  - id: num_responses
    type: array_length(true)
  - id: responses
    -orig-id: Responses
    type: share_fetchable_topic_response
    repeat: expr
    repeat-expr: num_responses.value
    doc: The response topics.
  - id: num_node_endpoints
    type: array_length(true)
  - id: node_endpoints
    -orig-id: NodeEndpoints
    type: node_endpoint
    repeat: expr
    repeat-expr: num_node_endpoints.value
    doc: Endpoints for all current leaders enumerated in PartitionData with error NOT_LEADER_OR_FOLLOWER.
  - id: num_tagged_fields
    type: unsigned_varint
  - id: tagged_fields
    type: tagged_field
    repeat: expr
    repeat-expr: num_tagged_fields.value
types:
  share_fetchable_topic_response:
    seq:
      - id: topic_id
        -orig-id: TopicId
        size: 16
        doc: The unique topic ID. UUID.
      - id: num_partitions
        type: array_length(true)
      - id: partitions
        -orig-id: Partitions
        type: partition_data
        repeat: expr
        repeat-expr: num_partitions.value
        doc: The topic partitions.
      - id: num_tagged_fields
        type: unsigned_varint
      - id: tagged_fields
        type: tagged_field
        repeat: expr
        repeat-expr: num_tagged_fields.value
  partition_data:
    seq:
      - id: partition_index
        -orig-id: PartitionIndex
        type: s4
        doc: The partition index.
      - id: error_code
        -orig-id: ErrorCode
        type: s2
        doc: The fetch error code, or 0 if there was no fetch error.
      - id: error_message
        -orig-id: ErrorMessage
        -default: "null"
        type: kafka_string(true)
        doc: The fetch error message, or null if there was no fetch error. Nullable.
      - id: acknowledge_error_code
        -orig-id: AcknowledgeErrorCode
        type: s2
        doc: The acknowledge error code, or 0 if there was no acknowledge error.
      - id: acknowledge_error_message
        -orig-id: AcknowledgeErrorMessage
        -default: "null"
        type: kafka_string(true)
        doc: The acknowledge error message, or null if there was no acknowledge error. Nullable.
      - id: current_leader
        -orig-id: CurrentLeader
        type: leader_id_and_epoch
        doc: The current leader of the partition.
      - id: records
        -orig-id: Records
        type: kafka_records(true)
        doc: The record data.
      - id: num_acquired_records
        type: array_length(true)
      - id: acquired_records
        -orig-id: AcquiredRecords
        type: acquired_records
        repeat: expr
        repeat-expr: num_acquired_records.value
        doc: The acquired records.
      - id: num_tagged_fields
        type: unsigned_varint
      - id: tagged_fields
        type: tagged_field
        repeat: expr
        repeat-expr: num_tagged_fields.value
  leader_id_and_epoch:
    seq:
      - id: leader_id
        -orig-id: LeaderId
        type: s4
        doc: The ID of the current leader or -1 if the leader is unknown.
      - id: leader_epoch
        -orig-id: LeaderEpoch
        type: s4
        doc: The latest known leader epoch.
      - id: num_tagged_fields
        type: unsigned_varint
      - id: tagged_fields
        type: tagged_field
        repeat: expr
        repeat-expr: num_tagged_fields.value
  acquired_records:
    seq:
      - id: first_offset
        -orig-id: FirstOffset
        type: s8
        doc: The earliest offset in this batch of acquired records.
      - id: last_offset
        -orig-id: LastOffset
        type: s8
        doc: The last offset of this batch of acquired records.
      - id: delivery_count
        -orig-id: DeliveryCount
        type: s2
        doc: The delivery count of this batch of acquired records.
      - id: num_tagged_fields
        type: unsigned_varint
      - id: tagged_fields
        type: tagged_field
        repeat: expr
        repeat-expr: num_tagged_fields.value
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
