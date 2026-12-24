# Generated from Apache Kafka 4.4.0, ConsumerProtocolSubscription.json. DO NOT EDIT.
meta:
  id: consumer_protocol_subscription
  title: Kafka ConsumerProtocolSubscription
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

  Subscription part of the Consumer Protocol.

  The current implementation assumes that future versions will not break compatibility. When
  it encounters a newer version, it parses it using the current format. This basically means
  that new versions cannot remove or reorder any of the existing fields.
  Version 1 added the "OwnedPartitions" field to allow assigner know what partitions each member owned
  Version 2 added a new field "GenerationId" to indicate if the member has out-of-date ownedPartitions.
  Version 3 adds rack id to enable rack-aware assignment.
params:
  - id: api_version
    type: s2
seq:
  - id: num_topics
    type: array_length(false)
  - id: topics
    -orig-id: Topics
    type: kafka_string(false)
    repeat: expr
    repeat-expr: num_topics.value
    doc: The topics that the member wants to consume.
  - id: user_data
    -orig-id: UserData
    -default: "null"
    type: kafka_bytes(false)
    doc: User data that will be passed back to the consumer. Nullable.
  - id: num_owned_partitions
    type: array_length(false)
    if: api_version >= 1
  - id: owned_partitions
    -orig-id: OwnedPartitions
    type: topic_partition
    repeat: expr
    repeat-expr: num_owned_partitions.value
    if: api_version >= 1
    doc: The partitions that the member owns.
  - id: generation_id
    -orig-id: GenerationId
    -default: "-1"
    type: s4
    if: api_version >= 2
    doc: The generation id of the member.
  - id: rack_id
    -orig-id: RackId
    -default: "null"
    type: kafka_string(false)
    if: api_version >= 3
    doc: The rack id of the member. Nullable.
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
        doc: The partition ids.
