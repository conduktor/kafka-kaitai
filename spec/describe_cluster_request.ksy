# Generated from Apache Kafka 4.4.0, DescribeClusterRequest.json. DO NOT EDIT.
meta:
  id: describe_cluster_request
  title: Kafka DescribeClusterRequest
  license: Apache-2.0
  ks-version: "0.11"
  imports:
    - tagged_field
    - unsigned_varint
  endian: be
doc: |-
  Valid versions: 0-2.
  Flexible versions: 0+.

  Version 1 adds EndpointType for KIP-919 support.
  Version 2 adds IncludeFencedBrokers for KIP-1073 support.
params:
  - id: api_version
    type: s2
seq:
  - id: include_cluster_authorized_operations
    -orig-id: IncludeClusterAuthorizedOperations
    type: u1
    doc: Whether to include cluster authorized operations. Boolean.
  - id: endpoint_type
    -orig-id: EndpointType
    -default: "1"
    type: s1
    if: api_version >= 1
    doc: The endpoint type to describe. 1=brokers, 2=controllers.
  - id: include_fenced_brokers
    -orig-id: IncludeFencedBrokers
    type: u1
    if: api_version >= 2
    doc: Whether to include fenced brokers when listing brokers. Boolean.
  - id: num_tagged_fields
    type: unsigned_varint
  - id: tagged_fields
    type: tagged_field
    repeat: expr
    repeat-expr: num_tagged_fields.value
