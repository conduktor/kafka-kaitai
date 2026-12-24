# Generated from Apache Kafka 4.4.0, StreamsGroupTopologyDescriptionUpdateRequest.json. DO NOT EDIT.
meta:
  id: streams_group_topology_description_update_request
  title: Kafka StreamsGroupTopologyDescriptionUpdateRequest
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
  - id: group_id
    -orig-id: GroupId
    -entity-type: groupId
    type: kafka_string(true)
    doc: The streams group identifier.
  - id: member_id
    -orig-id: MemberId
    type: kafka_string(true)
    doc: The ID of the streams group member sending the push. The broker validates that this member is still in the group; mismatches (including when the group itself has been deleted) are rejected with UNKNOWN_MEMBER_ID so the client treats itself as fenced and rejoins.
  - id: topology_epoch
    -orig-id: TopologyEpoch
    type: s4
    doc: The epoch of the topology being described.
  - id: topology_description
    -orig-id: TopologyDescription
    type: topology_description_struct
    doc: The topology description.
  - id: num_tagged_fields
    type: unsigned_varint
  - id: tagged_fields
    type: tagged_field
    repeat: expr
    repeat-expr: num_tagged_fields.value
types:
  topology_description_struct:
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
