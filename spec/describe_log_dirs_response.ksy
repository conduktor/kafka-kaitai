# Generated from Apache Kafka 4.4.0, DescribeLogDirsResponse.json. DO NOT EDIT.
meta:
  id: describe_log_dirs_response
  title: Kafka DescribeLogDirsResponse
  license: Apache-2.0
  ks-version: "0.11"
  imports:
    - array_length
    - kafka_string
    - tagged_field
    - unsigned_varint
  endian: be
doc: |-
  Valid versions: 1-5.
  Flexible versions: 2+.

  Version 0 was removed in Apache Kafka 4.0, Version 1 is the new baseline.
  Starting in version 1, on quota violation, brokers send out responses before throttling.
  Version 2 is the first flexible version.
  Version 3 adds the top-level ErrorCode field
  Version 4 adds the TotalBytes and UsableBytes fields
  Version 5 adds IsCordoned field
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
    if: api_version >= 3
    doc: The error code, or 0 if there was no error.
  - id: num_results
    type: array_length(api_version >= 2)
  - id: results
    -orig-id: Results
    type: describe_log_dirs_result(api_version)
    repeat: expr
    repeat-expr: num_results.value
    doc: The log directories.
  - id: num_tagged_fields
    type: unsigned_varint
    if: api_version >= 2
  - id: tagged_fields
    type: tagged_field
    repeat: expr
    repeat-expr: num_tagged_fields.value
    if: api_version >= 2
types:
  describe_log_dirs_result:
    params:
      - id: api_version
        type: s2
    seq:
      - id: error_code
        -orig-id: ErrorCode
        type: s2
        doc: The error code, or 0 if there was no error.
      - id: log_dir
        -orig-id: LogDir
        type: kafka_string(api_version >= 2)
        doc: The absolute log directory path.
      - id: num_topics
        type: array_length(api_version >= 2)
      - id: topics
        -orig-id: Topics
        type: describe_log_dirs_topic(api_version)
        repeat: expr
        repeat-expr: num_topics.value
        doc: The topics.
      - id: total_bytes
        -orig-id: TotalBytes
        -default: "-1"
        type: s8
        if: api_version >= 4
        doc: The total size in bytes of the volume the log directory is in. This value does not include the size of data stored in remote storage.
      - id: usable_bytes
        -orig-id: UsableBytes
        -default: "-1"
        type: s8
        if: api_version >= 4
        doc: The usable size in bytes of the volume the log directory is in. This value does not include the size of data stored in remote storage.
      - id: is_cordoned
        -orig-id: IsCordoned
        -default: "false"
        type: u1
        if: api_version >= 5
        doc: True if this log directory is cordoned. Boolean.
      - id: num_tagged_fields
        type: unsigned_varint
        if: api_version >= 2
      - id: tagged_fields
        type: tagged_field
        repeat: expr
        repeat-expr: num_tagged_fields.value
        if: api_version >= 2
  describe_log_dirs_topic:
    params:
      - id: api_version
        type: s2
    seq:
      - id: name
        -orig-id: Name
        -entity-type: topicName
        type: kafka_string(api_version >= 2)
        doc: The topic name.
      - id: num_partitions
        type: array_length(api_version >= 2)
      - id: partitions
        -orig-id: Partitions
        type: describe_log_dirs_partition(api_version)
        repeat: expr
        repeat-expr: num_partitions.value
        doc: The partitions.
      - id: num_tagged_fields
        type: unsigned_varint
        if: api_version >= 2
      - id: tagged_fields
        type: tagged_field
        repeat: expr
        repeat-expr: num_tagged_fields.value
        if: api_version >= 2
  describe_log_dirs_partition:
    params:
      - id: api_version
        type: s2
    seq:
      - id: partition_index
        -orig-id: PartitionIndex
        type: s4
        doc: The partition index.
      - id: partition_size
        -orig-id: PartitionSize
        type: s8
        doc: The size of the log segments in this partition in bytes.
      - id: offset_lag
        -orig-id: OffsetLag
        type: s8
        doc: The lag of the log's LEO w.r.t. partition's HW (if it is the current log for the partition) or current replica's LEO (if it is the future log for the partition).
      - id: is_future_key
        -orig-id: IsFutureKey
        type: u1
        doc: True if this log is created by AlterReplicaLogDirsRequest and will replace the current log of the replica in the future. Boolean.
      - id: num_tagged_fields
        type: unsigned_varint
        if: api_version >= 2
      - id: tagged_fields
        type: tagged_field
        repeat: expr
        repeat-expr: num_tagged_fields.value
        if: api_version >= 2
