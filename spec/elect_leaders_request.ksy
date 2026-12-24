# Generated from Apache Kafka 4.4.0, ElectLeadersRequest.json. DO NOT EDIT.
meta:
  id: elect_leaders_request
  title: Kafka ElectLeadersRequest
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
  Flexible versions: 2+.

  Version 1 implements multiple leader election types, as described by KIP-460.

  Version 2 is the first flexible version.
params:
  - id: api_version
    type: s2
seq:
  - id: election_type
    -orig-id: ElectionType
    type: s1
    if: api_version >= 1
    doc: Type of elections to conduct for the partition. A value of '0' elects the preferred replica. A value of '1' elects the first live replica if there are no in-sync replica.
  - id: num_topic_partitions
    type: array_length(api_version >= 2)
  - id: topic_partitions
    -orig-id: TopicPartitions
    type: topic_partitions_struct(api_version)
    repeat: expr
    repeat-expr: num_topic_partitions.value
    if: num_topic_partitions.value >= 0
    doc: The topic partitions to elect leaders. Nullable.
  - id: timeout_ms
    -orig-id: TimeoutMs
    -default: "60000"
    type: s4
    doc: The time in ms to wait for the election to complete.
  - id: num_tagged_fields
    type: unsigned_varint
    if: api_version >= 2
  - id: tagged_fields
    type: tagged_field
    repeat: expr
    repeat-expr: num_tagged_fields.value
    if: api_version >= 2
types:
  topic_partitions_struct:
    params:
      - id: api_version
        type: s2
    seq:
      - id: topic
        -orig-id: Topic
        -entity-type: topicName
        type: kafka_string(api_version >= 2)
        doc: The name of a topic.
      - id: num_partitions
        type: array_length(api_version >= 2)
      - id: partitions
        -orig-id: Partitions
        type: s4
        repeat: expr
        repeat-expr: num_partitions.value
        doc: The partitions of this topic whose leader should be elected.
      - id: num_tagged_fields
        type: unsigned_varint
        if: api_version >= 2
      - id: tagged_fields
        type: tagged_field
        repeat: expr
        repeat-expr: num_tagged_fields.value
        if: api_version >= 2
