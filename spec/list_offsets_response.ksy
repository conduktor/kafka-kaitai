# Generated from Apache Kafka 4.4.0, ListOffsetsResponse.json. DO NOT EDIT.
meta:
  id: list_offsets_response
  title: Kafka ListOffsetsResponse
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

  Version 1 removes the offsets array in favor of returning a single offset.
  Version 1 also adds the timestamp associated with the returned offset.

  Version 2 adds the throttle time.

  Starting in version 3, on quota violation, brokers send out responses before throttling.

  Version 4 adds the leader epoch, which is used for fencing.

  Version 5 adds a new error code, OFFSET_NOT_AVAILABLE.

  Version 6 enables flexible versions.

  Version 7 is the same as version 6 (KIP-734).

  Version 8 enables listing offsets by local log start offset.
  This is the earliest log start offset in the local log. (KIP-405).

  Version 9 enables listing offsets by last tiered offset (KIP-1005).

  Version 10 enables async remote list offsets support (KIP-1075)

  Version 11 enables listing offsets by earliest pending upload offset (KIP-1023)
params:
  - id: api_version
    type: s2
seq:
  - id: throttle_time_ms
    -orig-id: ThrottleTimeMs
    type: s4
    if: api_version >= 2
    doc: The duration in milliseconds for which the request was throttled due to a quota violation, or zero if the request did not violate any quota.
  - id: num_topics
    type: array_length(api_version >= 6)
  - id: topics
    -orig-id: Topics
    type: list_offsets_topic_response(api_version)
    repeat: expr
    repeat-expr: num_topics.value
    doc: Each topic in the response.
  - id: num_tagged_fields
    type: unsigned_varint
    if: api_version >= 6
  - id: tagged_fields
    type: tagged_field
    repeat: expr
    repeat-expr: num_tagged_fields.value
    if: api_version >= 6
types:
  list_offsets_topic_response:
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
        type: list_offsets_partition_response(api_version)
        repeat: expr
        repeat-expr: num_partitions.value
        doc: Each partition in the response.
      - id: num_tagged_fields
        type: unsigned_varint
        if: api_version >= 6
      - id: tagged_fields
        type: tagged_field
        repeat: expr
        repeat-expr: num_tagged_fields.value
        if: api_version >= 6
  list_offsets_partition_response:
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
        doc: The partition error code, or 0 if there was no error.
      - id: timestamp
        -orig-id: Timestamp
        -default: "-1"
        type: s8
        doc: The timestamp associated with the returned offset.
      - id: offset
        -orig-id: Offset
        -default: "-1"
        type: s8
        doc: The returned offset.
      - id: leader_epoch
        -orig-id: LeaderEpoch
        -default: "-1"
        type: s4
        if: api_version >= 4
        doc: The leader epoch associated with the returned offset.
      - id: num_tagged_fields
        type: unsigned_varint
        if: api_version >= 6
      - id: tagged_fields
        type: tagged_field
        repeat: expr
        repeat-expr: num_tagged_fields.value
        if: api_version >= 6
