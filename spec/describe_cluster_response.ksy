# Generated from Apache Kafka 4.4.0, DescribeClusterResponse.json. DO NOT EDIT.
meta:
  id: describe_cluster_response
  title: Kafka DescribeClusterResponse
  license: Apache-2.0
  ks-version: "0.11"
  imports:
    - array_length
    - kafka_string
    - tagged_field
    - unsigned_varint
  endian: be
doc: |-
  Valid versions: 0-2.
  Flexible versions: 0+.

  Version 1 adds the EndpointType field, and makes MISMATCHED_ENDPOINT_TYPE and
  UNSUPPORTED_ENDPOINT_TYPE valid top-level response error codes.
  Version 2 adds IsFenced field to Brokers for KIP-1073 support.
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
    doc: The top-level error code, or 0 if there was no error.
  - id: error_message
    -orig-id: ErrorMessage
    -default: "null"
    type: kafka_string(true)
    doc: The top-level error message, or null if there was no error. Nullable.
  - id: endpoint_type
    -orig-id: EndpointType
    -default: "1"
    type: s1
    if: api_version >= 1
    doc: The endpoint type that was described. 1=brokers, 2=controllers.
  - id: cluster_id
    -orig-id: ClusterId
    type: kafka_string(true)
    doc: The cluster ID that responding broker belongs to.
  - id: controller_id
    -orig-id: ControllerId
    -default: "-1"
    -entity-type: brokerId
    type: s4
    doc: The ID of the controller. When handled by a controller, returns the current voter leader ID. When handled by a broker, returns a random alive broker ID as a fallback.
  - id: num_brokers
    type: array_length(true)
  - id: brokers
    -orig-id: Brokers
    type: describe_cluster_broker(api_version)
    repeat: expr
    repeat-expr: num_brokers.value
    doc: Each broker in the response.
  - id: cluster_authorized_operations
    -orig-id: ClusterAuthorizedOperations
    -default: "-2147483648"
    type: s4
    doc: 32-bit bitfield to represent authorized operations for this cluster.
  - id: num_tagged_fields
    type: unsigned_varint
  - id: tagged_fields
    type: tagged_field
    repeat: expr
    repeat-expr: num_tagged_fields.value
types:
  describe_cluster_broker:
    params:
      - id: api_version
        type: s2
    seq:
      - id: broker_id
        -orig-id: BrokerId
        -entity-type: brokerId
        type: s4
        doc: The broker ID.
      - id: host
        -orig-id: Host
        type: kafka_string(true)
        doc: The broker hostname.
      - id: port
        -orig-id: Port
        type: s4
        doc: The broker port.
      - id: rack
        -orig-id: Rack
        -default: "null"
        type: kafka_string(true)
        doc: The rack of the broker, or null if it has not been assigned to a rack. Nullable.
      - id: is_fenced
        -orig-id: IsFenced
        type: u1
        if: api_version >= 2
        doc: Whether the broker is fenced Boolean.
      - id: num_tagged_fields
        type: unsigned_varint
      - id: tagged_fields
        type: tagged_field
        repeat: expr
        repeat-expr: num_tagged_fields.value
