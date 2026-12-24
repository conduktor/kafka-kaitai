# Generated from Apache Kafka 4.4.0, CreatePartitionsRequest.json. DO NOT EDIT.
meta:
  id: create_partitions_request
  title: Kafka CreatePartitionsRequest
  license: Apache-2.0
  ks-version: "0.11"
  imports:
    - array_length
    - kafka_string
    - tagged_field
    - unsigned_varint
  endian: be
doc: |-
  Valid versions: 0-3.
  Flexible versions: 2+.

  Version 1 is the same as version 0.

  Version 2 adds flexible version support

  Version 3 is identical to version 2 but may return a THROTTLING_QUOTA_EXCEEDED error
  in the response if the partitions creation is throttled (KIP-599).
params:
  - id: api_version
    type: s2
seq:
  - id: num_topics
    type: array_length(api_version >= 2)
  - id: topics
    -orig-id: Topics
    type: create_partitions_topic(api_version)
    repeat: expr
    repeat-expr: num_topics.value
    doc: Each topic that we want to create new partitions inside.
  - id: timeout_ms
    -orig-id: TimeoutMs
    type: s4
    doc: The time in ms to wait for the partitions to be created.
  - id: validate_only
    -orig-id: ValidateOnly
    type: u1
    doc: If true, then validate the request, but don't actually increase the number of partitions. Boolean.
  - id: num_tagged_fields
    type: unsigned_varint
    if: api_version >= 2
  - id: tagged_fields
    type: tagged_field
    repeat: expr
    repeat-expr: num_tagged_fields.value
    if: api_version >= 2
types:
  create_partitions_topic:
    params:
      - id: api_version
        type: s2
    seq:
      - id: name
        -orig-id: Name
        -entity-type: topicName
        type: kafka_string(api_version >= 2)
        doc: The topic name.
      - id: count
        -orig-id: Count
        type: s4
        doc: The new partition count.
      - id: num_assignments
        type: array_length(api_version >= 2)
      - id: assignments
        -orig-id: Assignments
        type: create_partitions_assignment(api_version)
        repeat: expr
        repeat-expr: num_assignments.value
        if: num_assignments.value >= 0
        doc: The new partition assignments. Nullable.
      - id: num_tagged_fields
        type: unsigned_varint
        if: api_version >= 2
      - id: tagged_fields
        type: tagged_field
        repeat: expr
        repeat-expr: num_tagged_fields.value
        if: api_version >= 2
  create_partitions_assignment:
    params:
      - id: api_version
        type: s2
    seq:
      - id: num_broker_ids
        type: array_length(api_version >= 2)
      - id: broker_ids
        -orig-id: BrokerIds
        -entity-type: brokerId
        type: s4
        repeat: expr
        repeat-expr: num_broker_ids.value
        doc: The assigned broker IDs.
      - id: num_tagged_fields
        type: unsigned_varint
        if: api_version >= 2
      - id: tagged_fields
        type: tagged_field
        repeat: expr
        repeat-expr: num_tagged_fields.value
        if: api_version >= 2
