# Generated from Apache Kafka 4.4.0, ApiVersionsRequest.json. DO NOT EDIT.
meta:
  id: api_versions_request
  title: Kafka ApiVersionsRequest
  license: Apache-2.0
  ks-version: "0.11"
  imports:
    - kafka_string
    - tagged_field
    - unsigned_varint
  endian: be
doc: |-
  Valid versions: 0-5.
  Flexible versions: 3+.

  Versions 0 through 2 of ApiVersionsRequest are the same.

  Version 3 is the first flexible version and adds ClientSoftwareName and ClientSoftwareVersion.

  Version 4 fixes KAFKA-17011, which blocked SupportedFeatures.MinVersion in the response from being 0.

  Version 5 introduces ClusterId and NodeId checking and REBOOTSTRAP_REQUIRED error (KIP-1242).
params:
  - id: api_version
    type: s2
seq:
  - id: client_software_name
    -orig-id: ClientSoftwareName
    type: kafka_string(true)
    if: api_version >= 3
    doc: The name of the client.
  - id: client_software_version
    -orig-id: ClientSoftwareVersion
    type: kafka_string(true)
    if: api_version >= 3
    doc: The version of the client.
  - id: cluster_id
    -orig-id: ClusterId
    -default: "null"
    type: kafka_string(true)
    if: api_version >= 5
    doc: The cluster ID the client intends to connect to. Provide both ClusterId and NodeId, if known. Nullable.
  - id: node_id
    -orig-id: NodeId
    -default: "-1"
    type: s4
    if: api_version >= 5
    doc: The node ID the client intends to connect to. Provide both ClusterId and NodeId, if known.
  - id: num_tagged_fields
    type: unsigned_varint
    if: api_version >= 3
  - id: tagged_fields
    type: tagged_field
    repeat: expr
    repeat-expr: num_tagged_fields.value
    if: api_version >= 3
