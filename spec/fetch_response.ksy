# Generated from Apache Kafka 4.4.0, FetchResponse.json. DO NOT EDIT.
meta:
  id: fetch_response
  title: Kafka FetchResponse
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
  Valid versions: 4-18.
  Flexible versions: 12+.

  Versions 0-3 were removed in Apache Kafka 4.0, Version 4 is the new baseline.

  Version 1 adds throttle time. Version 2 and 3 are the same as version 1.

  Version 4 adds features for transactional consumption.

  Version 5 adds LogStartOffset to indicate the earliest available offset of
  partition data that can be consumed.

  Starting in version 6, we may return KAFKA_STORAGE_ERROR as an error code.

  Version 7 adds incremental fetch request support.

  Starting in version 8, on quota violation, brokers send out responses before throttling.

  Version 9 is the same as version 8.

  Version 10 indicates that the response data can use the ZStd compression
  algorithm, as described in KIP-110.
  Version 12 adds support for flexible versions, epoch detection through the `TruncationOffset` field,
  and leader discovery through the `CurrentLeader` field

  Version 13 replaces the topic name field with topic ID (KIP-516).

  Version 14 is the same as version 13 but it also receives a new error called OffsetMovedToTieredStorageException (KIP-405)

  Version 15 is the same as version 14 (KIP-903).

  Version 16 adds the 'NodeEndpoints' field (KIP-951).

  Version 17 no changes to the response (KIP-853).

  Version 18 no changes to the response (KIP-1166)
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
    if: api_version >= 7
    doc: The top level response error code.
  - id: session_id
    -orig-id: SessionId
    -default: "0"
    type: s4
    if: api_version >= 7
    doc: The fetch session ID, or 0 if this is not part of a fetch session.
  - id: num_responses
    type: array_length(api_version >= 12)
  - id: responses
    -orig-id: Responses
    type: fetchable_topic_response(api_version)
    repeat: expr
    repeat-expr: num_responses.value
    doc: The response topics.
  - id: num_tagged_fields
    type: unsigned_varint
    if: api_version >= 12
  - id: tagged_fields
    type: fetch_response_tagged_field
    repeat: expr
    repeat-expr: num_tagged_fields.value
    if: api_version >= 12
types:
  fetchable_topic_response:
    params:
      - id: api_version
        type: s2
    seq:
      - id: topic
        -orig-id: Topic
        -entity-type: topicName
        type: kafka_string(api_version >= 12)
        if: api_version <= 12
        doc: The topic name.
      - id: topic_id
        -orig-id: TopicId
        size: 16
        if: api_version >= 13
        doc: The unique topic ID. UUID.
      - id: num_partitions
        type: array_length(api_version >= 12)
      - id: partitions
        -orig-id: Partitions
        type: partition_data(api_version)
        repeat: expr
        repeat-expr: num_partitions.value
        doc: The topic partitions.
      - id: num_tagged_fields
        type: unsigned_varint
        if: api_version >= 12
      - id: tagged_fields
        type: tagged_field
        repeat: expr
        repeat-expr: num_tagged_fields.value
        if: api_version >= 12
  partition_data:
    params:
      - id: api_version
        type: s2
    seq:
      - id: partition_index
        -orig-id: PartitionIndex
        type: s4
        doc: The partition index.
      - id: error_code
        -orig-id: ErrorCode
        type: s2
        doc: The error code, or 0 if there was no fetch error.
      - id: high_watermark
        -orig-id: HighWatermark
        type: s8
        doc: The current high water mark.
      - id: last_stable_offset
        -orig-id: LastStableOffset
        -default: "-1"
        type: s8
        doc: The last stable offset (or LSO) of the partition. This is the last offset such that the state of all transactional records prior to this offset have been decided (ABORTED or COMMITTED).
      - id: log_start_offset
        -orig-id: LogStartOffset
        -default: "-1"
        type: s8
        if: api_version >= 5
        doc: The current log start offset.
      - id: num_aborted_transactions
        type: array_length(api_version >= 12)
      - id: aborted_transactions
        -orig-id: AbortedTransactions
        type: aborted_transaction(api_version)
        repeat: expr
        repeat-expr: num_aborted_transactions.value
        if: num_aborted_transactions.value >= 0
        doc: The aborted transactions. Nullable.
      - id: preferred_read_replica
        -orig-id: PreferredReadReplica
        -default: "-1"
        -entity-type: brokerId
        type: s4
        if: api_version >= 11
        doc: The preferred read replica for the consumer to use on its next fetch request.
      - id: records
        -orig-id: Records
        type: kafka_records(api_version >= 12)
        doc: The record data. Nullable.
      - id: num_tagged_fields
        type: unsigned_varint
        if: api_version >= 12
      - id: tagged_fields
        type: partition_data_tagged_field
        repeat: expr
        repeat-expr: num_tagged_fields.value
        if: api_version >= 12
  epoch_end_offset:
    seq:
      - id: epoch
        -orig-id: Epoch
        -default: "-1"
        type: s4
        doc: The largest epoch.
      - id: end_offset
        -orig-id: EndOffset
        -default: "-1"
        type: s8
        doc: The end offset of the epoch.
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
  snapshot_id:
    seq:
      - id: end_offset
        -orig-id: EndOffset
        -default: "-1"
        type: s8
        doc: The end offset of the epoch.
      - id: epoch
        -orig-id: Epoch
        -default: "-1"
        type: s4
        doc: The largest epoch.
      - id: num_tagged_fields
        type: unsigned_varint
      - id: tagged_fields
        type: tagged_field
        repeat: expr
        repeat-expr: num_tagged_fields.value
  aborted_transaction:
    params:
      - id: api_version
        type: s2
    seq:
      - id: producer_id
        -orig-id: ProducerId
        -entity-type: producerId
        type: s8
        doc: The producer id associated with the aborted transaction.
      - id: first_offset
        -orig-id: FirstOffset
        type: s8
        doc: The first offset in the aborted transaction.
      - id: num_tagged_fields
        type: unsigned_varint
        if: api_version >= 12
      - id: tagged_fields
        type: tagged_field
        repeat: expr
        repeat-expr: num_tagged_fields.value
        if: api_version >= 12
  partition_data_tagged_field:
    seq:
      - id: tag
        type: unsigned_varint
      - id: len_data
        type: unsigned_varint
      - id: content
        type:
          switch-on: tag.value.as<s4>
          cases:
            0: partition_data_diverging_epoch_tag
            1: partition_data_current_leader_tag
            2: partition_data_snapshot_id_tag
        size: len_data.value
  partition_data_diverging_epoch_tag:
    seq:
      - id: diverging_epoch
        -orig-id: DivergingEpoch
        type: epoch_end_offset
        doc: In case divergence is detected based on the `LastFetchedEpoch` and `FetchOffset` in the request, this field indicates the largest epoch and its end offset such that subsequent records are known to diverge.
  partition_data_current_leader_tag:
    seq:
      - id: current_leader
        -orig-id: CurrentLeader
        type: leader_id_and_epoch
        doc: The current leader of the partition.
  partition_data_snapshot_id_tag:
    seq:
      - id: snapshot_id
        -orig-id: SnapshotId
        type: snapshot_id
        doc: In the case of fetching an offset less than the LogStartOffset, this is the end offset and epoch that should be used in the FetchSnapshot request.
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
  fetch_response_tagged_field:
    seq:
      - id: tag
        type: unsigned_varint
      - id: len_data
        type: unsigned_varint
      - id: content
        type:
          switch-on: tag.value.as<s4>
          cases:
            0: fetch_response_node_endpoints_tag
        size: len_data.value
  fetch_response_node_endpoints_tag:
    seq:
      - id: num_node_endpoints
        type: array_length(true)
      - id: node_endpoints
        -orig-id: NodeEndpoints
        type: node_endpoint
        repeat: expr
        repeat-expr: num_node_endpoints.value
        doc: Endpoints for all current-leaders enumerated in PartitionData, with errors NOT_LEADER_OR_FOLLOWER & FENCED_LEADER_EPOCH.
