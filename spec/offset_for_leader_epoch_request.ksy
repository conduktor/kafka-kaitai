# Generated from Apache Kafka 4.4.0, OffsetForLeaderEpochRequest.json. DO NOT EDIT.
meta:
  id: offset_for_leader_epoch_request
  title: Kafka OffsetForLeaderEpochRequest
  license: Apache-2.0
  ks-version: "0.11"
  imports:
    - array_length
    - kafka_string
    - tagged_field
    - unsigned_varint
  endian: be
doc: |-
  Valid versions: 2-4.
  Flexible versions: 4+.

  Versions 0-1 were removed in Apache Kafka 4.0, Version 2 is the new baseline.

  Version 1 is the same as version 0.

  Version 2 adds the current leader epoch to support fencing.

  Version 3 adds ReplicaId (the default is -2 which conventionally represents a
  "debug" consumer which is allowed to see offsets beyond the high watermark).
  Followers will use this replicaId when using an older version of the protocol.

  Version 4 enables flexible versions.
params:
  - id: api_version
    type: s2
seq:
  - id: replica_id
    -orig-id: ReplicaId
    -default: "-2"
    -entity-type: brokerId
    type: s4
    if: api_version >= 3
    doc: The broker ID of the follower, of -1 if this request is from a consumer.
  - id: num_topics
    type: array_length(api_version >= 4)
  - id: topics
    -orig-id: Topics
    type: offset_for_leader_topic(api_version)
    repeat: expr
    repeat-expr: num_topics.value
    doc: Each topic to get offsets for.
  - id: num_tagged_fields
    type: unsigned_varint
    if: api_version >= 4
  - id: tagged_fields
    type: tagged_field
    repeat: expr
    repeat-expr: num_tagged_fields.value
    if: api_version >= 4
types:
  offset_for_leader_topic:
    params:
      - id: api_version
        type: s2
    seq:
      - id: topic
        -orig-id: Topic
        -entity-type: topicName
        type: kafka_string(api_version >= 4)
        doc: The topic name.
      - id: num_partitions
        type: array_length(api_version >= 4)
      - id: partitions
        -orig-id: Partitions
        type: offset_for_leader_partition(api_version)
        repeat: expr
        repeat-expr: num_partitions.value
        doc: Each partition to get offsets for.
      - id: num_tagged_fields
        type: unsigned_varint
        if: api_version >= 4
      - id: tagged_fields
        type: tagged_field
        repeat: expr
        repeat-expr: num_tagged_fields.value
        if: api_version >= 4
  offset_for_leader_partition:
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
        doc: An epoch used to fence consumers/replicas with old metadata. If the epoch provided by the client is larger than the current epoch known to the broker, then the UNKNOWN_LEADER_EPOCH error code will be returned. If the provided epoch is smaller, then the FENCED_LEADER_EPOCH error code will be returned.
      - id: leader_epoch
        -orig-id: LeaderEpoch
        type: s4
        doc: The epoch to look up an offset for.
      - id: num_tagged_fields
        type: unsigned_varint
        if: api_version >= 4
      - id: tagged_fields
        type: tagged_field
        repeat: expr
        repeat-expr: num_tagged_fields.value
        if: api_version >= 4
