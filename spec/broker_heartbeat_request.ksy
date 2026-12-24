# Generated from Apache Kafka 4.4.0, BrokerHeartbeatRequest.json. DO NOT EDIT.
meta:
  id: broker_heartbeat_request
  title: Kafka BrokerHeartbeatRequest
  license: Apache-2.0
  ks-version: "0.11"
  imports:
    - array_length
    - unsigned_varint
  endian: be
doc: |-
  Valid versions: 0-2.
  Flexible versions: 0+.
params:
  - id: api_version
    type: s2
seq:
  - id: broker_id
    -orig-id: BrokerId
    -entity-type: brokerId
    type: s4
    doc: The broker ID.
  - id: broker_epoch
    -orig-id: BrokerEpoch
    -default: "-1"
    type: s8
    doc: The broker epoch.
  - id: current_metadata_offset
    -orig-id: CurrentMetadataOffset
    type: s8
    doc: The highest metadata offset which the broker has reached.
  - id: want_fence
    -orig-id: WantFence
    type: u1
    doc: True if the broker wants to be fenced, false otherwise. Boolean.
  - id: want_shut_down
    -orig-id: WantShutDown
    type: u1
    doc: True if the broker wants to be shut down, false otherwise. Boolean.
  - id: num_tagged_fields
    type: unsigned_varint
  - id: tagged_fields
    type: broker_heartbeat_request_tagged_field
    repeat: expr
    repeat-expr: num_tagged_fields.value
types:
  broker_heartbeat_request_tagged_field:
    seq:
      - id: tag
        type: unsigned_varint
      - id: len_data
        type: unsigned_varint
      - id: content
        type:
          switch-on: tag.value.as<s4>
          cases:
            0: broker_heartbeat_request_offline_log_dirs_tag
            1: broker_heartbeat_request_cordoned_log_dirs_tag
        size: len_data.value
  broker_heartbeat_request_offline_log_dirs_tag:
    seq:
      - id: num_offline_log_dirs
        type: array_length(true)
      - id: offline_log_dirs
        -orig-id: OfflineLogDirs
        size: 16
        repeat: expr
        repeat-expr: num_offline_log_dirs.value
        doc: Log directories that failed and went offline. UUID.
  broker_heartbeat_request_cordoned_log_dirs_tag:
    seq:
      - id: num_cordoned_log_dirs
        type: array_length(true)
      - id: cordoned_log_dirs
        -orig-id: CordonedLogDirs
        -default: "null"
        size: 16
        repeat: expr
        repeat-expr: num_cordoned_log_dirs.value
        if: num_cordoned_log_dirs.value >= 0
        doc: List of log directories that are cordoned. This is null before the broker reaches the RECOVERY state. UUID. Nullable.
