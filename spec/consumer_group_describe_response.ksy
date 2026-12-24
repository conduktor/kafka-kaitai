# Generated from Apache Kafka 4.4.0, ConsumerGroupDescribeResponse.json. DO NOT EDIT.
meta:
  id: consumer_group_describe_response
  title: Kafka ConsumerGroupDescribeResponse
  license: Apache-2.0
  ks-version: "0.11"
  imports:
    - array_length
    - kafka_string
    - tagged_field
    - unsigned_varint
  endian: be
doc: |-
  Valid versions: 0-1.
  Flexible versions: 0+.

  Version 1 adds MemberType field (KIP-1099).
params:
  - id: api_version
    type: s2
seq:
  - id: throttle_time_ms
    -orig-id: ThrottleTimeMs
    type: s4
    doc: The duration in milliseconds for which the request was throttled due to a quota violation, or zero if the request did not violate any quota.
  - id: num_groups
    type: array_length(true)
  - id: groups
    -orig-id: Groups
    type: described_group(api_version)
    repeat: expr
    repeat-expr: num_groups.value
    doc: Each described group.
  - id: num_tagged_fields
    type: unsigned_varint
  - id: tagged_fields
    type: tagged_field
    repeat: expr
    repeat-expr: num_tagged_fields.value
types:
  described_group:
    params:
      - id: api_version
        type: s2
    seq:
      - id: error_code
        -orig-id: ErrorCode
        type: s2
        doc: The describe error, or 0 if there was no error.
      - id: error_message
        -orig-id: ErrorMessage
        -default: "null"
        type: kafka_string(true)
        doc: The top-level error message, or null if there was no error. Nullable.
      - id: group_id
        -orig-id: GroupId
        -entity-type: groupId
        type: kafka_string(true)
        doc: The group ID string.
      - id: group_state
        -orig-id: GroupState
        type: kafka_string(true)
        doc: The group state string, or the empty string.
      - id: group_epoch
        -orig-id: GroupEpoch
        type: s4
        doc: The group epoch.
      - id: assignment_epoch
        -orig-id: AssignmentEpoch
        type: s4
        doc: The assignment epoch.
      - id: assignor_name
        -orig-id: AssignorName
        type: kafka_string(true)
        doc: The selected assignor.
      - id: num_members
        type: array_length(true)
      - id: members
        -orig-id: Members
        type: member(api_version)
        repeat: expr
        repeat-expr: num_members.value
        doc: The members.
      - id: authorized_operations
        -orig-id: AuthorizedOperations
        -default: "-2147483648"
        type: s4
        doc: 32-bit bitfield to represent authorized operations for this group.
      - id: num_tagged_fields
        type: unsigned_varint
      - id: tagged_fields
        type: tagged_field
        repeat: expr
        repeat-expr: num_tagged_fields.value
  member:
    params:
      - id: api_version
        type: s2
    seq:
      - id: member_id
        -orig-id: MemberId
        type: kafka_string(true)
        doc: The member ID.
      - id: instance_id
        -orig-id: InstanceId
        -default: "null"
        type: kafka_string(true)
        doc: The member instance ID. Nullable.
      - id: rack_id
        -orig-id: RackId
        -default: "null"
        type: kafka_string(true)
        doc: The member rack ID. Nullable.
      - id: member_epoch
        -orig-id: MemberEpoch
        type: s4
        doc: The current member epoch.
      - id: client_id
        -orig-id: ClientId
        type: kafka_string(true)
        doc: The client ID.
      - id: client_host
        -orig-id: ClientHost
        type: kafka_string(true)
        doc: The client host.
      - id: num_subscribed_topic_names
        type: array_length(true)
      - id: subscribed_topic_names
        -orig-id: SubscribedTopicNames
        -entity-type: topicName
        type: kafka_string(true)
        repeat: expr
        repeat-expr: num_subscribed_topic_names.value
        doc: The subscribed topic names.
      - id: subscribed_topic_regex
        -orig-id: SubscribedTopicRegex
        -default: "null"
        type: kafka_string(true)
        doc: the subscribed topic regex otherwise or null of not provided. Nullable.
      - id: assignment
        -orig-id: Assignment
        type: assignment
        doc: The current assignment.
      - id: target_assignment
        -orig-id: TargetAssignment
        type: assignment
        doc: The target assignment.
      - id: member_type
        -orig-id: MemberType
        -default: "-1"
        type: s1
        if: api_version >= 1
        doc: -1 for unknown. 0 for classic member. +1 for consumer member.
      - id: num_tagged_fields
        type: unsigned_varint
      - id: tagged_fields
        type: tagged_field
        repeat: expr
        repeat-expr: num_tagged_fields.value
  topic_partitions:
    seq:
      - id: topic_id
        -orig-id: TopicId
        size: 16
        doc: The topic ID. UUID.
      - id: topic_name
        -orig-id: TopicName
        -entity-type: topicName
        type: kafka_string(true)
        doc: The topic name.
      - id: num_partitions
        type: array_length(true)
      - id: partitions
        -orig-id: Partitions
        type: s4
        repeat: expr
        repeat-expr: num_partitions.value
        doc: The partitions.
      - id: num_tagged_fields
        type: unsigned_varint
      - id: tagged_fields
        type: tagged_field
        repeat: expr
        repeat-expr: num_tagged_fields.value
  assignment:
    seq:
      - id: num_topic_partitions
        type: array_length(true)
      - id: topic_partitions
        -orig-id: TopicPartitions
        type: topic_partitions
        repeat: expr
        repeat-expr: num_topic_partitions.value
        doc: The assigned topic-partitions to the member.
      - id: num_tagged_fields
        type: unsigned_varint
      - id: tagged_fields
        type: tagged_field
        repeat: expr
        repeat-expr: num_tagged_fields.value
