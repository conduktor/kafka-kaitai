# Generated from Apache Kafka 4.4.0, StreamsGroupDescribeResponse.json. DO NOT EDIT.
meta:
  id: streams_group_describe_response
  title: Kafka StreamsGroupDescribeResponse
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

  Version 1 adds TopologyDescription and TopologyDescriptionStatus (KIP-1331),
  and AssignorName (KIP-1357).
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
      - id: topology_presence
        type: s1
        doc: Negative when topology is null.
      - id: topology
        -orig-id: Topology
        -default: "null"
        type: topology
        if: topology_presence >= 0
        doc: The topology metadata currently initialized for the streams application. Can be null in case of a describe error. Nullable.
      - id: num_members
        type: array_length(true)
      - id: members
        -orig-id: Members
        type: member
        repeat: expr
        repeat-expr: num_members.value
        doc: The members.
      - id: authorized_operations
        -orig-id: AuthorizedOperations
        -default: "-2147483648"
        type: s4
        doc: 32-bit bitfield to represent authorized operations for this group.
      - id: topology_description_presence
        type: s1
        if: api_version >= 1
        doc: Negative when topology_description is null.
      - id: topology_description
        -orig-id: TopologyDescription
        -default: "null"
        type: topology_description
        if: api_version >= 1 and topology_description_presence >= 0
        doc: The full topology description for this group. Non-null if and only if TopologyDescriptionStatus is AVAILABLE (3); null otherwise. Nullable.
      - id: topology_description_status
        -orig-id: TopologyDescriptionStatus
        -default: "0"
        type: s1
        if: api_version >= 1
        doc: 'The status of the topology description for this group, paired with TopologyDescription: 0=NOT_REQUESTED (client did not set IncludeTopologyDescription; TopologyDescription is null); 1=NOT_STORED (no description recorded for this group; TopologyDescription is null); 2=ERROR (broker failed to fetch the description, see broker logs; TopologyDescription is null); 3=AVAILABLE (TopologyDescription is non-null and carries the description).'
      - id: assignor_name
        -orig-id: AssignorName
        -default: "null"
        type: kafka_string(true)
        if: api_version >= 1
        doc: The task assignor that the group coordinator will use for the next assignment computation. This may differ from the assignor that computed the current assignment, because changing the assignor configuration does not trigger a rebalance. Null in case of a describe error. Nullable.
      - id: num_tagged_fields
        type: unsigned_varint
      - id: tagged_fields
        type: tagged_field
        repeat: expr
        repeat-expr: num_tagged_fields.value
  topology:
    seq:
      - id: epoch
        -orig-id: Epoch
        type: s4
        doc: The epoch of the currently initialized topology for this group.
      - id: num_subtopologies
        type: array_length(true)
      - id: subtopologies
        -orig-id: Subtopologies
        -default: "null"
        type: subtopology
        repeat: expr
        repeat-expr: num_subtopologies.value
        if: num_subtopologies.value >= 0
        doc: The subtopologies of the streams application. This contains the configured subtopologies, where the number of partitions are set and any regular expressions are resolved to actual topics. Null if the group is uninitialized, source topics are missing or incorrectly partitioned. Nullable.
      - id: num_tagged_fields
        type: unsigned_varint
      - id: tagged_fields
        type: tagged_field
        repeat: expr
        repeat-expr: num_tagged_fields.value
  subtopology:
    seq:
      - id: subtopology_id
        -orig-id: SubtopologyId
        type: kafka_string(true)
        doc: String to uniquely identify the subtopology.
      - id: num_source_topics
        type: array_length(true)
      - id: source_topics
        -orig-id: SourceTopics
        -entity-type: topicName
        type: kafka_string(true)
        repeat: expr
        repeat-expr: num_source_topics.value
        doc: The topics the subtopology reads from.
      - id: num_repartition_sink_topics
        type: array_length(true)
      - id: repartition_sink_topics
        -orig-id: RepartitionSinkTopics
        -entity-type: topicName
        type: kafka_string(true)
        repeat: expr
        repeat-expr: num_repartition_sink_topics.value
        doc: The repartition topics the subtopology writes to.
      - id: num_state_changelog_topics
        type: array_length(true)
      - id: state_changelog_topics
        -orig-id: StateChangelogTopics
        type: topic_info
        repeat: expr
        repeat-expr: num_state_changelog_topics.value
        doc: The set of state changelog topics associated with this subtopology. Created automatically.
      - id: num_repartition_source_topics
        type: array_length(true)
      - id: repartition_source_topics
        -orig-id: RepartitionSourceTopics
        type: topic_info
        repeat: expr
        repeat-expr: num_repartition_source_topics.value
        doc: The set of source topics that are internally created repartition topics. Created automatically.
      - id: num_tagged_fields
        type: unsigned_varint
      - id: tagged_fields
        type: tagged_field
        repeat: expr
        repeat-expr: num_tagged_fields.value
  member:
    seq:
      - id: member_id
        -orig-id: MemberId
        type: kafka_string(true)
        doc: The member ID.
      - id: member_epoch
        -orig-id: MemberEpoch
        type: s4
        doc: The member epoch.
      - id: instance_id
        -orig-id: InstanceId
        -default: "null"
        type: kafka_string(true)
        doc: The member instance ID for static membership. Nullable.
      - id: rack_id
        -orig-id: RackId
        -default: "null"
        type: kafka_string(true)
        doc: The rack ID. Nullable.
      - id: client_id
        -orig-id: ClientId
        type: kafka_string(true)
        doc: The client ID.
      - id: client_host
        -orig-id: ClientHost
        type: kafka_string(true)
        doc: The client host.
      - id: topology_epoch
        -orig-id: TopologyEpoch
        type: s4
        doc: The epoch of the topology on the client.
      - id: process_id
        -orig-id: ProcessId
        type: kafka_string(true)
        doc: Identity of the streams instance that may have multiple clients.
      - id: user_endpoint_presence
        type: s1
        doc: Negative when user_endpoint is null.
      - id: user_endpoint
        -orig-id: UserEndpoint
        -default: "null"
        type: endpoint
        if: user_endpoint_presence >= 0
        doc: User-defined endpoint for Interactive Queries. Null if not defined for this client. Nullable.
      - id: num_client_tags
        type: array_length(true)
      - id: client_tags
        -orig-id: ClientTags
        type: key_value
        repeat: expr
        repeat-expr: num_client_tags.value
        doc: Used for rack-aware assignment algorithm.
      - id: num_task_offsets
        type: array_length(true)
      - id: task_offsets
        -orig-id: TaskOffsets
        type: task_offset
        repeat: expr
        repeat-expr: num_task_offsets.value
        doc: Cumulative changelog offsets for tasks.
      - id: num_task_end_offsets
        type: array_length(true)
      - id: task_end_offsets
        -orig-id: TaskEndOffsets
        type: task_offset
        repeat: expr
        repeat-expr: num_task_end_offsets.value
        doc: Cumulative changelog end offsets for tasks.
      - id: assignment
        -orig-id: Assignment
        type: assignment
        doc: The current assignment.
      - id: target_assignment
        -orig-id: TargetAssignment
        type: assignment
        doc: The target assignment.
      - id: is_classic
        -orig-id: IsClassic
        type: u1
        doc: True for classic members that have not been upgraded yet. Boolean.
      - id: num_tagged_fields
        type: unsigned_varint
      - id: tagged_fields
        type: tagged_field
        repeat: expr
        repeat-expr: num_tagged_fields.value
  endpoint:
    seq:
      - id: host
        -orig-id: Host
        type: kafka_string(true)
        doc: host of the endpoint
      - id: port
        -orig-id: Port
        type: u2
        doc: port of the endpoint
      - id: num_tagged_fields
        type: unsigned_varint
      - id: tagged_fields
        type: tagged_field
        repeat: expr
        repeat-expr: num_tagged_fields.value
  task_offset:
    seq:
      - id: subtopology_id
        -orig-id: SubtopologyId
        type: kafka_string(true)
        doc: The subtopology identifier.
      - id: partition
        -orig-id: Partition
        type: s4
        doc: The partition.
      - id: offset
        -orig-id: Offset
        type: s8
        doc: The offset.
      - id: num_tagged_fields
        type: unsigned_varint
      - id: tagged_fields
        type: tagged_field
        repeat: expr
        repeat-expr: num_tagged_fields.value
  assignment:
    seq:
      - id: num_active_tasks
        type: array_length(true)
      - id: active_tasks
        -orig-id: ActiveTasks
        type: task_ids
        repeat: expr
        repeat-expr: num_active_tasks.value
        doc: Active tasks for this client.
      - id: num_standby_tasks
        type: array_length(true)
      - id: standby_tasks
        -orig-id: StandbyTasks
        type: task_ids
        repeat: expr
        repeat-expr: num_standby_tasks.value
        doc: Standby tasks for this client.
      - id: num_warmup_tasks
        type: array_length(true)
      - id: warmup_tasks
        -orig-id: WarmupTasks
        type: task_ids
        repeat: expr
        repeat-expr: num_warmup_tasks.value
        doc: Warm-up tasks for this client.
      - id: num_tagged_fields
        type: unsigned_varint
      - id: tagged_fields
        type: tagged_field
        repeat: expr
        repeat-expr: num_tagged_fields.value
  task_ids:
    seq:
      - id: subtopology_id
        -orig-id: SubtopologyId
        type: kafka_string(true)
        doc: The subtopology identifier.
      - id: num_partitions
        type: array_length(true)
      - id: partitions
        -orig-id: Partitions
        type: s4
        repeat: expr
        repeat-expr: num_partitions.value
        doc: The partitions of the input topics processed by this member.
      - id: num_tagged_fields
        type: unsigned_varint
      - id: tagged_fields
        type: tagged_field
        repeat: expr
        repeat-expr: num_tagged_fields.value
  key_value:
    seq:
      - id: key
        -orig-id: Key
        type: kafka_string(true)
        doc: key of the config
      - id: value
        -orig-id: Value
        type: kafka_string(true)
        doc: value of the config
      - id: num_tagged_fields
        type: unsigned_varint
      - id: tagged_fields
        type: tagged_field
        repeat: expr
        repeat-expr: num_tagged_fields.value
  topic_info:
    seq:
      - id: name
        -orig-id: Name
        -entity-type: topicName
        type: kafka_string(true)
        doc: The name of the topic.
      - id: partitions
        -orig-id: Partitions
        type: s4
        doc: The number of partitions in the topic. Can be 0 if no specific number of partitions is enforced. Always 0 for changelog topics.
      - id: replication_factor
        -orig-id: ReplicationFactor
        type: s2
        doc: The replication factor of the topic. Can be 0 if the default replication factor should be used.
      - id: num_topic_configs
        type: array_length(true)
      - id: topic_configs
        -orig-id: TopicConfigs
        type: key_value
        repeat: expr
        repeat-expr: num_topic_configs.value
        doc: Topic-level configurations as key-value pairs.
      - id: num_tagged_fields
        type: unsigned_varint
      - id: tagged_fields
        type: tagged_field
        repeat: expr
        repeat-expr: num_tagged_fields.value
  topology_description:
    seq:
      - id: num_subtopologies
        type: array_length(true)
      - id: subtopologies
        -orig-id: Subtopologies
        type: topology_description_subtopology
        repeat: expr
        repeat-expr: num_subtopologies.value
        doc: The subtopologies that make up this topology.
      - id: num_global_stores
        type: array_length(true)
      - id: global_stores
        -orig-id: GlobalStores
        type: topology_description_global_store
        repeat: expr
        repeat-expr: num_global_stores.value
        doc: Global state stores used by this topology.
      - id: num_tagged_fields
        type: unsigned_varint
      - id: tagged_fields
        type: tagged_field
        repeat: expr
        repeat-expr: num_tagged_fields.value
  topology_description_subtopology:
    seq:
      - id: subtopology_id
        -orig-id: SubtopologyId
        type: kafka_string(true)
        doc: The subtopology identifier, unique within the topology.
      - id: num_nodes
        type: array_length(true)
      - id: nodes
        -orig-id: Nodes
        type: topology_description_node
        repeat: expr
        repeat-expr: num_nodes.value
        doc: The processing nodes in this subtopology.
      - id: num_tagged_fields
        type: unsigned_varint
      - id: tagged_fields
        type: tagged_field
        repeat: expr
        repeat-expr: num_tagged_fields.value
  topology_description_node:
    seq:
      - id: name
        -orig-id: Name
        type: kafka_string(true)
        doc: The name of this node (e.g., KSTREAM-SOURCE-0000000000).
      - id: node_type
        -orig-id: NodeType
        type: s1
        doc: 'The type of this node: 1=SOURCE, 2=PROCESSOR, 3=SINK.'
      - id: num_source_topics
        type: array_length(true)
      - id: source_topics
        -orig-id: SourceTopics
        -entity-type: topicName
        type: kafka_string(true)
        repeat: expr
        repeat-expr: num_source_topics.value
        doc: The source topics this node reads from. Defined only for source nodes, may be empty if source topics are dynamically determined.
      - id: sink_topic
        -orig-id: SinkTopic
        -default: "null"
        -entity-type: topicName
        type: kafka_string(true)
        doc: The topic this node writes to. Defined only for sink nodes, may be null if sink topic is dynamically determined. Nullable.
      - id: num_stores
        type: array_length(true)
      - id: stores
        -orig-id: Stores
        type: kafka_string(true)
        repeat: expr
        repeat-expr: num_stores.value
        doc: The state store names accessed by this node. Defined only for processor nodes.
      - id: num_successors
        type: array_length(true)
      - id: successors
        -orig-id: Successors
        type: kafka_string(true)
        repeat: expr
        repeat-expr: num_successors.value
        doc: The names of successor nodes in the processing graph. Predecessor relationships are reconstructed from this field.
      - id: num_tagged_fields
        type: unsigned_varint
      - id: tagged_fields
        type: tagged_field
        repeat: expr
        repeat-expr: num_tagged_fields.value
  topology_description_global_store:
    seq:
      - id: source
        -orig-id: Source
        type: topology_description_node
        doc: The source node providing data to the global store.
      - id: processor
        -orig-id: Processor
        type: topology_description_node
        doc: The processor node that populates the global store.
      - id: num_tagged_fields
        type: unsigned_varint
      - id: tagged_fields
        type: tagged_field
        repeat: expr
        repeat-expr: num_tagged_fields.value
