# Generated from Apache Kafka 4.4.0, BrokerRegistrationRequest.json. DO NOT EDIT.
meta:
  id: broker_registration_request
  title: Kafka BrokerRegistrationRequest
  license: Apache-2.0
  ks-version: "0.11"
  imports:
    - array_length
    - kafka_string
    - tagged_field
    - unsigned_varint
  endian: be
doc: |-
  Valid versions: 0-4.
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
  - id: cluster_id
    -orig-id: ClusterId
    type: kafka_string(true)
    doc: The cluster id of the broker process.
  - id: incarnation_id
    -orig-id: IncarnationId
    size: 16
    doc: The incarnation id of the broker process. UUID.
  - id: num_listeners
    type: array_length(true)
  - id: listeners
    -orig-id: Listeners
    type: listener
    repeat: expr
    repeat-expr: num_listeners.value
    doc: The listeners of this broker.
  - id: num_features
    type: array_length(true)
  - id: features
    -orig-id: Features
    type: feature
    repeat: expr
    repeat-expr: num_features.value
    doc: 'The features on this broker. Note: in v0-v3, features with MinSupportedVersion = 0 are omitted.'
  - id: rack
    -orig-id: Rack
    type: kafka_string(true)
    doc: The rack which this broker is in. Nullable.
  - id: is_migrating_zk_broker
    -orig-id: IsMigratingZkBroker
    -default: "false"
    type: u1
    if: api_version >= 1
    doc: If the required configurations for ZK migration are present, this value is set to true. Boolean.
  - id: num_log_dirs
    type: array_length(true)
    if: api_version >= 2
  - id: log_dirs
    -orig-id: LogDirs
    size: 16
    repeat: expr
    repeat-expr: num_log_dirs.value
    if: api_version >= 2
    doc: Log directories configured in this broker which are available. UUID.
  - id: previous_broker_epoch
    -orig-id: PreviousBrokerEpoch
    -default: "-1"
    type: s8
    if: api_version >= 3
    doc: The epoch before a clean shutdown.
  - id: num_tagged_fields
    type: unsigned_varint
  - id: tagged_fields
    type: tagged_field
    repeat: expr
    repeat-expr: num_tagged_fields.value
types:
  listener:
    seq:
      - id: name
        -orig-id: Name
        type: kafka_string(true)
        doc: The name of the endpoint.
      - id: host
        -orig-id: Host
        type: kafka_string(true)
        doc: The hostname.
      - id: port
        -orig-id: Port
        type: u2
        doc: The port.
      - id: security_protocol
        -orig-id: SecurityProtocol
        type: s2
        doc: The security protocol.
      - id: num_tagged_fields
        type: unsigned_varint
      - id: tagged_fields
        type: tagged_field
        repeat: expr
        repeat-expr: num_tagged_fields.value
  feature:
    seq:
      - id: name
        -orig-id: Name
        type: kafka_string(true)
        doc: The feature name.
      - id: min_supported_version
        -orig-id: MinSupportedVersion
        type: s2
        doc: The minimum supported feature level.
      - id: max_supported_version
        -orig-id: MaxSupportedVersion
        type: s2
        doc: The maximum supported feature level.
      - id: num_tagged_fields
        type: unsigned_varint
      - id: tagged_fields
        type: tagged_field
        repeat: expr
        repeat-expr: num_tagged_fields.value
