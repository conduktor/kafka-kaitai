# Generated from Apache Kafka 4.4.0, ListOffsetsRequest.json. DO NOT EDIT.
meta:
  id: list_offsets_request
  title: Kafka ListOffsetsRequest
  license: Apache-2.0
  ks-version: "0.11"
  imports:
    - array_length
    - kafka_string
    - tagged_field
    - unsigned_varint
  endian: be
doc: |-
  Valid versions: 1-11.
  Flexible versions: 6+.

  Version 0 was removed in Apache Kafka 4.0, Version 1 is the new baseline.

  Version 1 removes MaxNumOffsets.  From this version forward, only a single
  offset can be returned.

  Version 2 adds the isolation level, which is used for transactional reads.

  Version 3 is the same as version 2.

  Version 4 adds the current leader epoch, which is used for fencing.

  Version 5 is the same as version 4.

  Version 6 enables flexible versions.

  Version 7 enables listing offsets by max timestamp (KIP-734).

  Version 8 enables listing offsets by local log start offset (KIP-405).

  Version 9 enables listing offsets by last tiered offset (KIP-1005).

  Version 10 enables async remote list offsets support (KIP-1075)

  Version 11 enables listing offsets by earliest pending upload offset (KIP-1023)
params:
  - id: api_version
    type: s2
seq:
  - id: replica_id
    -orig-id: ReplicaId
    -entity-type: brokerId
    type: s4
    doc: The broker ID of the requester, or -1 if this request is being made by a normal consumer.
  - id: isolation_level
    -orig-id: IsolationLevel
    type: s1
    if: api_version >= 2
    doc: This setting controls the visibility of transactional records. Using READ_UNCOMMITTED (isolation_level = 0) makes all records visible. With READ_COMMITTED (isolation_level = 1), non-transactional and COMMITTED transactional records are visible. To be more concrete, READ_COMMITTED returns all data from offsets smaller than the current LSO (last stable offset), and enables the inclusion of the list of aborted transactions in the result, which allows consumers to discard ABORTED transactional records.
  - id: num_topics
    type: array_length(api_version >= 6)
  - id: topics
    -orig-id: Topics
    type: list_offsets_topic(api_version)
    repeat: expr
    repeat-expr: num_topics.value
    doc: Each topic in the request.
  - id: timeout_ms
    -orig-id: TimeoutMs
    type: s4
    if: api_version >= 10
    doc: The timeout to await a response in milliseconds for requests that require reading from remote storage for topics enabled with tiered storage.
  - id: num_tagged_fields
    type: unsigned_varint
    if: api_version >= 6
  - id: tagged_fields
    type: tagged_field
    repeat: expr
    repeat-expr: num_tagged_fields.value
    if: api_version >= 6
types:
  list_offsets_topic:
    params:
      - id: api_version
        type: s2
    seq:
      - id: name
        -orig-id: Name
        -entity-type: topicName
        type: kafka_string(api_version >= 6)
        doc: The topic name.
      - id: num_partitions
        type: array_length(api_version >= 6)
      - id: partitions
        -orig-id: Partitions
        type: list_offsets_partition(api_version)
        repeat: expr
        repeat-expr: num_partitions.value
        doc: Each partition in the request.
      - id: num_tagged_fields
        type: unsigned_varint
        if: api_version >= 6
      - id: tagged_fields
        type: tagged_field
        repeat: expr
        repeat-expr: num_tagged_fields.value
        if: api_version >= 6
  list_offsets_partition:
    params:
      - id: api_version
        type: s2
    seq:
      - id: partition_index
        -orig-id: PartitionIndex
        type: s4
        doc: The partition index.
      - id: current_leader_epoch
        -orig-id: CurrentLeaderEpoch
        -default: "-1"
        type: s4
        if: api_version >= 4
        doc: The current leader epoch.
      - id: timestamp
        -orig-id: Timestamp
        type: s8
        doc: The current timestamp.
      - id: num_tagged_fields
        type: unsigned_varint
        if: api_version >= 6
      - id: tagged_fields
        type: tagged_field
        repeat: expr
        repeat-expr: num_tagged_fields.value
        if: api_version >= 6
