# Generated from Apache Kafka 4.4.0, AlterReplicaLogDirsResponse.json. DO NOT EDIT.
meta:
  id: alter_replica_log_dirs_response
  title: Kafka AlterReplicaLogDirsResponse
  license: Apache-2.0
  ks-version: "0.11"
  imports:
    - array_length
    - kafka_string
    - tagged_field
    - unsigned_varint
  endian: be
doc: |-
  Valid versions: 1-2.
  Flexible versions: 2+.

  Version 0 was removed in Apache Kafka 4.0, Version 1 is the new baseline.
  Starting in version 1, on quota violation brokers send out responses before throttling.
  Version 2 enables flexible versions.
params:
  - id: api_version
    type: s2
seq:
  - id: throttle_time_ms
    -orig-id: ThrottleTimeMs
    type: s4
    doc: Duration in milliseconds for which the request was throttled due to a quota violation, or zero if the request did not violate any quota.
  - id: num_results
    type: array_length(api_version >= 2)
  - id: results
    -orig-id: Results
    type: alter_replica_log_dir_topic_result(api_version)
    repeat: expr
    repeat-expr: num_results.value
    doc: The results for each topic.
  - id: num_tagged_fields
    type: unsigned_varint
    if: api_version >= 2
  - id: tagged_fields
    type: tagged_field
    repeat: expr
    repeat-expr: num_tagged_fields.value
    if: api_version >= 2
types:
  alter_replica_log_dir_topic_result:
    params:
      - id: api_version
        type: s2
    seq:
      - id: topic_name
        -orig-id: TopicName
        -entity-type: topicName
        type: kafka_string(api_version >= 2)
        doc: The name of the topic.
      - id: num_partitions
        type: array_length(api_version >= 2)
      - id: partitions
        -orig-id: Partitions
        type: alter_replica_log_dir_partition_result(api_version)
        repeat: expr
        repeat-expr: num_partitions.value
        doc: The results for each partition.
      - id: num_tagged_fields
        type: unsigned_varint
        if: api_version >= 2
      - id: tagged_fields
        type: tagged_field
        repeat: expr
        repeat-expr: num_tagged_fields.value
        if: api_version >= 2
  alter_replica_log_dir_partition_result:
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
        doc: The error code, or 0 if there was no error.
      - id: num_tagged_fields
        type: unsigned_varint
        if: api_version >= 2
      - id: tagged_fields
        type: tagged_field
        repeat: expr
        repeat-expr: num_tagged_fields.value
        if: api_version >= 2
