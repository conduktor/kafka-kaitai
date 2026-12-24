# Generated from Apache Kafka 4.4.0, GetTelemetrySubscriptionsRequest.json. DO NOT EDIT.
meta:
  id: get_telemetry_subscriptions_request
  title: Kafka GetTelemetrySubscriptionsRequest
  license: Apache-2.0
  ks-version: "0.11"
  imports:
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
    doc: Unique id for this client instance, must be set to 0 on the first request. UUID.
  - id: num_tagged_fields
    type: unsigned_varint
  - id: tagged_fields
    type: tagged_field
    repeat: expr
    repeat-expr: num_tagged_fields.value
