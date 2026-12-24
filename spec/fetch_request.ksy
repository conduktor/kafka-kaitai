# Generated from Apache Kafka 4.4.0, FetchRequest.json. DO NOT EDIT.
meta:
  id: fetch_request
  title: Kafka FetchRequest
  license: Apache-2.0
  ks-version: "0.11"
  imports:
    - array_length
    - kafka_string
    - tagged_field
    - unsigned_varint
  endian: be
doc: |-
  Valid versions: 4-18.
  Flexible versions: 12+.

  Versions 0-3 were removed in Apache Kafka 4.0, Version 4 is the new baseline.

  Version 1 is the same as version 0.
  Starting in Version 2, the requester must be able to handle Kafka Log
  Message format version 1.
  Version 3 adds MaxBytes.  Starting in version 3, the partition ordering in
  the request is now relevant.  Partitions will be processed in the order
  they appear in the request.

  Version 4 adds IsolationLevel.  Starting in version 4, the requestor must be
  able to handle Kafka log message format version 2.

  Version 5 adds LogStartOffset to indicate the earliest available offset of
  partition data that can be consumed.

  Version 6 is the same as version 5.

  Version 7 adds incremental fetch request support.

  Version 8 is the same as version 7.

  Version 9 adds CurrentLeaderEpoch, as described in KIP-320.

  Version 10 indicates that we can use the ZStd compression algorithm, as
  described in KIP-110.
  Version 12 adds flexible versions support as well as epoch validation through
  the `LastFetchedEpoch` field

  Version 13 replaces topic names with topic IDs (KIP-516). May return UNKNOWN_TOPIC_ID error code.

  Version 14 is the same as version 13 but it also receives a new error called OffsetMovedToTieredStorageException(KIP-405)

  Version 15 adds the ReplicaState which includes new field ReplicaEpoch and the ReplicaId. Also,
  deprecate the old ReplicaId field and set its default value to -1. (KIP-903)

  Version 16 is the same as version 15 (KIP-951).

  Version 17 adds directory id support from KIP-853

  Version 18 adds high-watermark from KIP-1166
params:
  - id: api_version
    type: s2
seq:
  - id: replica_id
    -orig-id: ReplicaId
    -default: "-1"
    -entity-type: brokerId
    type: s4
    if: api_version <= 14
    doc: The broker ID of the follower, of -1 if this request is from a consumer.
  - id: max_wait_ms
    -orig-id: MaxWaitMs
    type: s4
    doc: The maximum time in milliseconds to wait for the response.
  - id: min_bytes
    -orig-id: MinBytes
    type: s4
    doc: The minimum bytes to accumulate in the response.
  - id: max_bytes
    -orig-id: MaxBytes
    -default: "0x7fffffff"
    type: s4
    doc: The maximum bytes to fetch.  See KIP-74 for cases where this limit may not be honored.
  - id: isolation_level
    -orig-id: IsolationLevel
    -default: "0"
    type: s1
    doc: This setting controls the visibility of transactional records. Using READ_UNCOMMITTED (isolation_level = 0) makes all records visible. With READ_COMMITTED (isolation_level = 1), non-transactional and COMMITTED transactional records are visible. To be more concrete, READ_COMMITTED returns all data from offsets smaller than the current LSO (last stable offset), and enables the inclusion of the list of aborted transactions in the result, which allows consumers to discard ABORTED transactional records.
  - id: session_id
    -orig-id: SessionId
    -default: "0"
    type: s4
    if: api_version >= 7
    doc: The fetch session ID.
  - id: session_epoch
    -orig-id: SessionEpoch
    -default: "-1"
    type: s4
    if: api_version >= 7
    doc: The fetch session epoch, which is used for ordering requests in a session.
  - id: num_topics
    type: array_length(api_version >= 12)
  - id: topics
    -orig-id: Topics
    type: fetch_topic(api_version)
    repeat: expr
    repeat-expr: num_topics.value
    doc: The topics to fetch.
  - id: num_forgotten_topics_data
    type: array_length(api_version >= 12)
    if: api_version >= 7
  - id: forgotten_topics_data
    -orig-id: ForgottenTopicsData
    type: forgotten_topic(api_version)
    repeat: expr
    repeat-expr: num_forgotten_topics_data.value
    if: api_version >= 7
    doc: In an incremental fetch request, the partitions to remove.
  - id: rack_id
    -orig-id: RackId
    type: kafka_string(api_version >= 12)
    if: api_version >= 11
    doc: Rack ID of the consumer making this request.
  - id: num_tagged_fields
    type: unsigned_varint
    if: api_version >= 12
  - id: tagged_fields
    type: fetch_request_tagged_field
    repeat: expr
    repeat-expr: num_tagged_fields.value
    if: api_version >= 12
types:
  replica_state_struct:
    seq:
      - id: replica_id
        -orig-id: ReplicaId
        -default: "-1"
        -entity-type: brokerId
        type: s4
        doc: The replica ID of the follower, or -1 if this request is from a consumer.
      - id: replica_epoch
        -orig-id: ReplicaEpoch
        -default: "-1"
        type: s8
        doc: The epoch of this follower, or -1 if not available.
      - id: num_tagged_fields
        type: unsigned_varint
      - id: tagged_fields
        type: tagged_field
        repeat: expr
        repeat-expr: num_tagged_fields.value
  fetch_topic:
    params:
      - id: api_version
        type: s2
    seq:
      - id: topic
        -orig-id: Topic
        -entity-type: topicName
        type: kafka_string(api_version >= 12)
        if: api_version <= 12
        doc: The name of the topic to fetch.
      - id: topic_id
        -orig-id: TopicId
        size: 16
        if: api_version >= 13
        doc: The unique topic ID. UUID.
      - id: num_partitions
        type: array_length(api_version >= 12)
      - id: partitions
        -orig-id: Partitions
        type: fetch_partition(api_version)
        repeat: expr
        repeat-expr: num_partitions.value
        doc: The partitions to fetch.
      - id: num_tagged_fields
        type: unsigned_varint
        if: api_version >= 12
      - id: tagged_fields
        type: tagged_field
        repeat: expr
        repeat-expr: num_tagged_fields.value
        if: api_version >= 12
  fetch_partition:
    params:
      - id: api_version
        type: s2
    seq:
      - id: partition
        -orig-id: Partition
        type: s4
        doc: The partition index.
      - id: current_leader_epoch
        -orig-id: CurrentLeaderEpoch
        -default: "-1"
        type: s4
        if: api_version >= 9
        doc: The current leader epoch of the partition.
      - id: fetch_offset
        -orig-id: FetchOffset
        type: s8
        doc: The message offset.
      - id: last_fetched_epoch
        -orig-id: LastFetchedEpoch
        -default: "-1"
        type: s4
        if: api_version >= 12
        doc: The epoch of the last fetched record or -1 if there is none.
      - id: log_start_offset
        -orig-id: LogStartOffset
        -default: "-1"
        type: s8
        if: api_version >= 5
        doc: The earliest available offset of the follower replica.  The field is only used when the request is sent by the follower.
      - id: partition_max_bytes
        -orig-id: PartitionMaxBytes
        type: s4
        doc: The maximum bytes to fetch from this partition.  See KIP-74 for cases where this limit may not be honored.
      - id: num_tagged_fields
        type: unsigned_varint
        if: api_version >= 12
      - id: tagged_fields
        type: fetch_partition_tagged_field
        repeat: expr
        repeat-expr: num_tagged_fields.value
        if: api_version >= 12
  fetch_partition_tagged_field:
    seq:
      - id: tag
        type: unsigned_varint
      - id: len_data
        type: unsigned_varint
      - id: content
        type:
          switch-on: tag.value.as<s4>
          cases:
            0: fetch_partition_replica_directory_id_tag
            1: fetch_partition_high_watermark_tag
        size: len_data.value
  fetch_partition_replica_directory_id_tag:
    seq:
      - id: replica_directory_id
        -orig-id: ReplicaDirectoryId
        size: 16
        doc: The directory id of the follower fetching. UUID.
  fetch_partition_high_watermark_tag:
    seq:
      - id: high_watermark
        -orig-id: HighWatermark
        -default: "9223372036854775807"
        type: s8
        doc: The high-watermark known by the replica. -1 if the high-watermark is not known and 9223372036854775807 if the feature is not supported.
  forgotten_topic:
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
        type: s4
        repeat: expr
        repeat-expr: num_partitions.value
        doc: The partitions indexes to forget.
      - id: num_tagged_fields
        type: unsigned_varint
        if: api_version >= 12
      - id: tagged_fields
        type: tagged_field
        repeat: expr
        repeat-expr: num_tagged_fields.value
        if: api_version >= 12
  fetch_request_tagged_field:
    seq:
      - id: tag
        type: unsigned_varint
      - id: len_data
        type: unsigned_varint
      - id: content
        type:
          switch-on: tag.value.as<s4>
          cases:
            0: fetch_request_cluster_id_tag
            1: fetch_request_replica_state_tag
        size: len_data.value
  fetch_request_cluster_id_tag:
    seq:
      - id: cluster_id
        -orig-id: ClusterId
        -default: "null"
        type: kafka_string(true)
        doc: The clusterId if known. This is used to validate metadata fetches prior to broker registration. Nullable.
  fetch_request_replica_state_tag:
    seq:
      - id: replica_state
        -orig-id: ReplicaState
        type: replica_state_struct
        doc: The state of the replica in the follower.
