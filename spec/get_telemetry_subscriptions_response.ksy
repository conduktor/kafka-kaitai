# Generated from Apache Kafka 4.4.0, GetTelemetrySubscriptionsResponse.json. DO NOT EDIT.
meta:
  id: get_telemetry_subscriptions_response
  title: Kafka GetTelemetrySubscriptionsResponse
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
  - id: throttle_time_ms
    -orig-id: ThrottleTimeMs
    type: s4
    doc: The duration in milliseconds for which the request was throttled due to a quota violation, or zero if the request did not violate any quota.
  - id: error_code
    -orig-id: ErrorCode
    type: s2
    doc: The error code, or 0 if there was no error.
  - id: client_instance_id
    -orig-id: ClientInstanceId
    size: 16
    doc: Assigned client instance id if ClientInstanceId was 0 in the request, else 0. UUID.
  - id: subscription_id
    -orig-id: SubscriptionId
    type: s4
    doc: Unique identifier for the current subscription set for this client instance.
  - id: num_accepted_compression_types
    type: array_length(true)
  - id: accepted_compression_types
    -orig-id: AcceptedCompressionTypes
    type: s1
    repeat: expr
    repeat-expr: num_accepted_compression_types.value
    doc: Compression types that broker accepts for the PushTelemetryRequest.
  - id: push_interval_ms
    -orig-id: PushIntervalMs
    type: s4
    doc: Configured push interval, which is the lowest configured interval in the current subscription set.
  - id: telemetry_max_bytes
    -orig-id: TelemetryMaxBytes
    type: s4
    doc: The maximum bytes of binary data the broker accepts in PushTelemetryRequest.
  - id: delta_temporality
    -orig-id: DeltaTemporality
    type: u1
    doc: Flag to indicate monotonic/counter metrics are to be emitted as deltas or cumulative values. Boolean.
  - id: num_requested_metrics
    type: array_length(true)
  - id: requested_metrics
    -orig-id: RequestedMetrics
    type: kafka_string(true)
    repeat: expr
    repeat-expr: num_requested_metrics.value
    doc: 'Requested metrics prefix string match. Empty array: No metrics subscribed, Array[0] empty string: All metrics subscribed.'
  - id: num_tagged_fields
    type: unsigned_varint
  - id: tagged_fields
    type: tagged_field
    repeat: expr
    repeat-expr: num_tagged_fields.value
