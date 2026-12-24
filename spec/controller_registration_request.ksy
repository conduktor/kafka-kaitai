# Generated from Apache Kafka 4.4.0, ControllerRegistrationRequest.json. DO NOT EDIT.
meta:
  id: controller_registration_request
  title: Kafka ControllerRegistrationRequest
  license: Apache-2.0
  ks-version: "0.11"
  imports:
    - array_length
    - kafka_string
    - tagged_field
    - unsigned_varint
  endian: be
doc: |-
  Valid versions: 0.
  Flexible versions: 0+.
params:
  - id: api_version
    type: s2
seq:
  - id: controller_id
    -orig-id: ControllerId
    type: s4
    doc: The ID of the controller to register.
  - id: incarnation_id
    -orig-id: IncarnationId
    size: 16
    doc: The controller incarnation ID, which is unique to each process run. UUID.
  - id: zk_migration_ready
    -orig-id: ZkMigrationReady
    type: u1
    doc: Set if the required configurations for ZK migration are present. Boolean.
  - id: num_listeners
    type: array_length(true)
  - id: listeners
    -orig-id: Listeners
    type: listener
    repeat: expr
    repeat-expr: num_listeners.value
    doc: The listeners of this controller.
  - id: num_features
    type: array_length(true)
  - id: features
    -orig-id: Features
    type: feature
    repeat: expr
    repeat-expr: num_features.value
    doc: The features on this controller.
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
