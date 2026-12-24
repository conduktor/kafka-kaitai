# Generated from Apache Kafka 4.4.0, FetchSnapshotRequest.json. DO NOT EDIT.
meta:
  id: fetch_snapshot_request
  title: Kafka FetchSnapshotRequest
  license: Apache-2.0
  ks-version: "0.11"
  imports:
    - array_length
    - kafka_string
    - tagged_field
    - unsigned_varint
  endian: be
doc: |-
  Valid versions: 0-1.
  Flexible versions: 0+.

  Version 1 adds replica directory id (KIP-853)
params:
  - id: api_version
    type: s2
seq:
  - id: replica_id
    -orig-id: ReplicaId
    -default: "-1"
    -entity-type: brokerId
    type: s4
    doc: The broker ID of the follower.
  - id: max_bytes
    -orig-id: MaxBytes
    -default: "0x7fffffff"
    type: s4
    doc: The maximum bytes to fetch from all of the snapshots.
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
    type: fetch_snapshot_request_tagged_field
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
      - id: partition
        -orig-id: Partition
        type: s4
        doc: The partition index.
      - id: current_leader_epoch
        -orig-id: CurrentLeaderEpoch
        type: s4
        doc: The current leader epoch of the partition, -1 for unknown leader epoch.
      - id: snapshot_id
        -orig-id: SnapshotId
        type: snapshot_id
        doc: The snapshot endOffset and epoch to fetch.
      - id: position
        -orig-id: Position
        type: s8
        doc: The byte position within the snapshot to start fetching from.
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
        doc: The end offset of the snapshot.
      - id: epoch
        -orig-id: Epoch
        type: s4
        doc: The epoch of the snapshot.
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
            0: partition_snapshot_replica_directory_id_tag
        size: len_data.value
  partition_snapshot_replica_directory_id_tag:
    seq:
      - id: replica_directory_id
        -orig-id: ReplicaDirectoryId
        size: 16
        doc: The directory id of the follower fetching. UUID.
  fetch_snapshot_request_tagged_field:
    seq:
      - id: tag
        type: unsigned_varint
      - id: len_data
        type: unsigned_varint
      - id: content
        type:
          switch-on: tag.value.as<s4>
          cases:
            0: fetch_snapshot_request_cluster_id_tag
        size: len_data.value
  fetch_snapshot_request_cluster_id_tag:
    seq:
      - id: cluster_id
        -orig-id: ClusterId
        -default: "null"
        type: kafka_string(true)
        doc: The clusterId if known, this is used to validate metadata fetches prior to broker registration. Nullable.
