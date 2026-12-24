# Generated from Apache Kafka 4.4.0, FetchSnapshotResponse.json. DO NOT EDIT.
meta:
  id: fetch_snapshot_response
  title: Kafka FetchSnapshotResponse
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
  Valid versions: 0-1.
  Flexible versions: 0+.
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
    doc: The top level response error code.
  - id: num_topics
    type: array_length(true)
  - id: topics
    -orig-id: Topics
    type: topic_snapshot
    repeat: expr
    repeat-expr: num_topics.value
    doc: The topics to fetch.
  - id: num_tagged_fields
    type: unsigned_varint
  - id: tagged_fields
    type: fetch_snapshot_response_tagged_field
    repeat: expr
    repeat-expr: num_tagged_fields.value
types:
  topic_snapshot:
    seq:
      - id: name
        -orig-id: Name
        -entity-type: topicName
        type: kafka_string(true)
        doc: The name of the topic to fetch.
      - id: num_partitions
        type: array_length(true)
      - id: partitions
        -orig-id: Partitions
        type: partition_snapshot
        repeat: expr
        repeat-expr: num_partitions.value
        doc: The partitions to fetch.
      - id: num_tagged_fields
        type: unsigned_varint
      - id: tagged_fields
        type: tagged_field
        repeat: expr
        repeat-expr: num_tagged_fields.value
  partition_snapshot:
    seq:
      - id: index
        -orig-id: Index
        type: s4
        doc: The partition index.
      - id: error_code
        -orig-id: ErrorCode
        type: s2
        doc: The error code, or 0 if there was no fetch error.
      - id: snapshot_id
        -orig-id: SnapshotId
        type: snapshot_id
        doc: The snapshot endOffset and epoch fetched.
      - id: size
        -orig-id: Size
        type: s8
        doc: The total size of the snapshot.
      - id: position
        -orig-id: Position
        type: s8
        doc: The starting byte position within the snapshot included in the Bytes field.
      - id: unaligned_records
        -orig-id: UnalignedRecords
        type: kafka_records(true)
        doc: Snapshot data in records format which may not be aligned on an offset boundary.
      - id: num_tagged_fields
        type: unsigned_varint
      - id: tagged_fields
        type: partition_snapshot_tagged_field
        repeat: expr
        repeat-expr: num_tagged_fields.value
  snapshot_id:
    seq:
      - id: end_offset
        -orig-id: EndOffset
        type: s8
        doc: The snapshot end offset.
      - id: epoch
        -orig-id: Epoch
        type: s4
        doc: The snapshot epoch.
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
        -entity-type: brokerId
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
  partition_snapshot_tagged_field:
    seq:
      - id: tag
        type: unsigned_varint
      - id: len_data
        type: unsigned_varint
      - id: content
        type:
          switch-on: tag.value.as<s4>
          cases:
            0: partition_snapshot_current_leader_tag
        size: len_data.value
  partition_snapshot_current_leader_tag:
    seq:
      - id: current_leader
        -orig-id: CurrentLeader
        type: leader_id_and_epoch
        doc: The leader of the partition at the time of the snapshot.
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
        type: u2
        doc: The node's port.
      - id: num_tagged_fields
        type: unsigned_varint
      - id: tagged_fields
        type: tagged_field
        repeat: expr
        repeat-expr: num_tagged_fields.value
  fetch_snapshot_response_tagged_field:
    seq:
      - id: tag
        type: unsigned_varint
      - id: len_data
        type: unsigned_varint
      - id: content
        type:
          switch-on: tag.value.as<s4>
          cases:
            0: fetch_snapshot_response_node_endpoints_tag
        size: len_data.value
  fetch_snapshot_response_node_endpoints_tag:
    seq:
      - id: num_node_endpoints
        type: array_length(true)
      - id: node_endpoints
        -orig-id: NodeEndpoints
        type: node_endpoint
        repeat: expr
        repeat-expr: num_node_endpoints.value
        doc: Endpoints for all current-leaders enumerated in PartitionSnapshot.
