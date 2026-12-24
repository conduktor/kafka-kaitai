# Generated from Apache Kafka 4.4.0, ConsumerProtocolAssignment.json. DO NOT EDIT.
meta:
  id: consumer_protocol_assignment
  title: Kafka ConsumerProtocolAssignment
  license: Apache-2.0
  ks-version: "0.11"
  imports:
    - array_length
    - kafka_bytes
    - kafka_string
  endian: be
doc: |-
  Valid versions: 0-3.
  Flexible versions: none.

  Assignment part of the Consumer Protocol.

  The current implementation assumes that future versions will not break compatibility. When
  it encounters a newer version, it parses it using the current format. This basically means
  that new versions cannot remove or reorder any of the existing fields.

  Version 2 is to support a new field "GenerationId" in ConsumerProtocolSubscription.
  Version 3 adds rack id to ConsumerProtocolSubscription.
params:
  - id: api_version
    type: s2
seq:
  - id: num_assigned_partitions
    type: array_length(false)
  - id: assigned_partitions
    -orig-id: AssignedPartitions
    type: topic_partition
    repeat: expr
    repeat-expr: num_assigned_partitions.value
    doc: The list of topics and partitions assigned to this consumer.
  - id: user_data
    -orig-id: UserData
    -default: "null"
    type: kafka_bytes(false)
    doc: User data. Nullable.
types:
  topic_partition:
    seq:
      - id: topic
        -orig-id: Topic
        -entity-type: topicName
        type: kafka_string(false)
        doc: The topic name.
      - id: num_partitions
        type: array_length(false)
      - id: partitions
        -orig-id: Partitions
        type: s4
        repeat: expr
        repeat-expr: num_partitions.value
        doc: The list of partitions assigned to this consumer.
