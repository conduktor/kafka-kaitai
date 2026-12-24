# Generated from Apache Kafka 4.4.0, PushTelemetryRequest.json. DO NOT EDIT.
meta:
  id: push_telemetry_request
  title: Kafka PushTelemetryRequest
  license: Apache-2.0
  ks-version: "0.11"
  imports:
    - kafka_bytes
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
  - id: client_instance_id
    -orig-id: ClientInstanceId
    size: 16
    doc: Unique id for this client instance. UUID.
  - id: subscription_id
    -orig-id: SubscriptionId
    type: s4
    doc: Unique identifier for the current subscription.
  - id: terminating
    -orig-id: Terminating
    type: u1
    doc: Client is terminating the connection. Boolean.
  - id: compression_type
    -orig-id: CompressionType
    type: s1
    doc: Compression codec used to compress the metrics.
  - id: metrics
    -orig-id: Metrics
    type: kafka_bytes(true)
    doc: Metrics encoded in OpenTelemetry MetricsData v1 protobuf format.
  - id: num_tagged_fields
    type: unsigned_varint
  - id: tagged_fields
    type: tagged_field
    repeat: expr
    repeat-expr: num_tagged_fields.value
