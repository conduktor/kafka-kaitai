# Generated from Apache Kafka 4.4.0. DO NOT EDIT.
meta:
  id: kafka_response
  title: Kafka response
  license: Apache-2.0
  ks-version: "0.11"
  imports:
    - response_header
    - produce_response
    - fetch_response
    - list_offsets_response
    - metadata_response
    - offset_commit_response
    - offset_fetch_response
    - find_coordinator_response
    - join_group_response
    - heartbeat_response
    - leave_group_response
    - sync_group_response
    - describe_groups_response
    - list_groups_response
    - sasl_handshake_response
    - api_versions_response
    - create_topics_response
    - delete_topics_response
    - delete_records_response
    - init_producer_id_response
    - offset_for_leader_epoch_response
    - add_partitions_to_txn_response
    - add_offsets_to_txn_response
    - end_txn_response
    - write_txn_markers_response
    - txn_offset_commit_response
    - describe_acls_response
    - create_acls_response
    - delete_acls_response
    - describe_configs_response
    - alter_configs_response
    - alter_replica_log_dirs_response
    - describe_log_dirs_response
    - sasl_authenticate_response
    - create_partitions_response
    - create_delegation_token_response
    - renew_delegation_token_response
    - expire_delegation_token_response
    - describe_delegation_token_response
    - delete_groups_response
    - elect_leaders_response
    - incremental_alter_configs_response
    - alter_partition_reassignments_response
    - list_partition_reassignments_response
    - offset_delete_response
    - describe_client_quotas_response
    - alter_client_quotas_response
    - describe_user_scram_credentials_response
    - alter_user_scram_credentials_response
    - vote_response
    - begin_quorum_epoch_response
    - end_quorum_epoch_response
    - describe_quorum_response
    - alter_partition_response
    - update_features_response
    - envelope_response
    - fetch_snapshot_response
    - describe_cluster_response
    - describe_producers_response
    - broker_registration_response
    - broker_heartbeat_response
    - unregister_broker_response
    - describe_transactions_response
    - list_transactions_response
    - allocate_producer_ids_response
    - consumer_group_heartbeat_response
    - consumer_group_describe_response
    - controller_registration_response
    - get_telemetry_subscriptions_response
    - push_telemetry_response
    - assign_replicas_to_dirs_response
    - list_config_resources_response
    - describe_topic_partitions_response
    - share_group_heartbeat_response
    - share_group_describe_response
    - share_fetch_response
    - share_acknowledge_response
    - add_raft_voter_response
    - remove_raft_voter_response
    - update_raft_voter_response
    - initialize_share_group_state_response
    - read_share_group_state_response
    - write_share_group_state_response
    - delete_share_group_state_response
    - read_share_group_state_summary_response
    - streams_group_heartbeat_response
    - streams_group_describe_response
    - describe_share_group_offsets_response
    - alter_share_group_offsets_response
    - delete_share_group_offsets_response
    - streams_group_topology_description_update_response
    - unregister_controller_response
  endian: be
doc: |-
  A Kafka response as sent on the wire: its size, its header, then its body.
  A response does not carry its API key or its version. Take them from the request with the same correlation ID.
  The body stays raw bytes when this Kafka release does not support the API key or its version.
params:
  - id: api_key
    type: s2
  - id: api_version
    type: s2
seq:
  - id: len_message
    type: s4
  - id: message
    type: response(api_key, api_version)
    size: len_message
types:
  response:
    params:
      - id: api_key
        type: s2
      - id: api_version
        type: s2
    seq:
      - id: header
        type: response_header(header_version.as<s2>)
      - id: body
        type:
          switch-on: 'is_supported ? api_key.as<s4> : (-1).as<s4>'
          cases:
            0: produce_response(body_version.as<s2>)
            1: fetch_response(body_version.as<s2>)
            2: list_offsets_response(body_version.as<s2>)
            3: metadata_response(body_version.as<s2>)
            8: offset_commit_response(body_version.as<s2>)
            9: offset_fetch_response(body_version.as<s2>)
            10: find_coordinator_response(body_version.as<s2>)
            11: join_group_response(body_version.as<s2>)
            12: heartbeat_response(body_version.as<s2>)
            13: leave_group_response(body_version.as<s2>)
            14: sync_group_response(body_version.as<s2>)
            15: describe_groups_response(body_version.as<s2>)
            16: list_groups_response(body_version.as<s2>)
            17: sasl_handshake_response(body_version.as<s2>)
            18: api_versions_response(body_version.as<s2>)
            19: create_topics_response(body_version.as<s2>)
            20: delete_topics_response(body_version.as<s2>)
            21: delete_records_response(body_version.as<s2>)
            22: init_producer_id_response(body_version.as<s2>)
            23: offset_for_leader_epoch_response(body_version.as<s2>)
            24: add_partitions_to_txn_response(body_version.as<s2>)
            25: add_offsets_to_txn_response(body_version.as<s2>)
            26: end_txn_response(body_version.as<s2>)
            27: write_txn_markers_response(body_version.as<s2>)
            28: txn_offset_commit_response(body_version.as<s2>)
            29: describe_acls_response(body_version.as<s2>)
            30: create_acls_response(body_version.as<s2>)
            31: delete_acls_response(body_version.as<s2>)
            32: describe_configs_response(body_version.as<s2>)
            33: alter_configs_response(body_version.as<s2>)
            34: alter_replica_log_dirs_response(body_version.as<s2>)
            35: describe_log_dirs_response(body_version.as<s2>)
            36: sasl_authenticate_response(body_version.as<s2>)
            37: create_partitions_response(body_version.as<s2>)
            38: create_delegation_token_response(body_version.as<s2>)
            39: renew_delegation_token_response(body_version.as<s2>)
            40: expire_delegation_token_response(body_version.as<s2>)
            41: describe_delegation_token_response(body_version.as<s2>)
            42: delete_groups_response(body_version.as<s2>)
            43: elect_leaders_response(body_version.as<s2>)
            44: incremental_alter_configs_response(body_version.as<s2>)
            45: alter_partition_reassignments_response(body_version.as<s2>)
            46: list_partition_reassignments_response(body_version.as<s2>)
            47: offset_delete_response(body_version.as<s2>)
            48: describe_client_quotas_response(body_version.as<s2>)
            49: alter_client_quotas_response(body_version.as<s2>)
            50: describe_user_scram_credentials_response(body_version.as<s2>)
            51: alter_user_scram_credentials_response(body_version.as<s2>)
            52: vote_response(body_version.as<s2>)
            53: begin_quorum_epoch_response(body_version.as<s2>)
            54: end_quorum_epoch_response(body_version.as<s2>)
            55: describe_quorum_response(body_version.as<s2>)
            56: alter_partition_response(body_version.as<s2>)
            57: update_features_response(body_version.as<s2>)
            58: envelope_response(body_version.as<s2>)
            59: fetch_snapshot_response(body_version.as<s2>)
            60: describe_cluster_response(body_version.as<s2>)
            61: describe_producers_response(body_version.as<s2>)
            62: broker_registration_response(body_version.as<s2>)
            63: broker_heartbeat_response(body_version.as<s2>)
            64: unregister_broker_response(body_version.as<s2>)
            65: describe_transactions_response(body_version.as<s2>)
            66: list_transactions_response(body_version.as<s2>)
            67: allocate_producer_ids_response(body_version.as<s2>)
            68: consumer_group_heartbeat_response(body_version.as<s2>)
            69: consumer_group_describe_response(body_version.as<s2>)
            70: controller_registration_response(body_version.as<s2>)
            71: get_telemetry_subscriptions_response(body_version.as<s2>)
            72: push_telemetry_response(body_version.as<s2>)
            73: assign_replicas_to_dirs_response(body_version.as<s2>)
            74: list_config_resources_response(body_version.as<s2>)
            75: describe_topic_partitions_response(body_version.as<s2>)
            76: share_group_heartbeat_response(body_version.as<s2>)
            77: share_group_describe_response(body_version.as<s2>)
            78: share_fetch_response(body_version.as<s2>)
            79: share_acknowledge_response(body_version.as<s2>)
            80: add_raft_voter_response(body_version.as<s2>)
            81: remove_raft_voter_response(body_version.as<s2>)
            82: update_raft_voter_response(body_version.as<s2>)
            83: initialize_share_group_state_response(body_version.as<s2>)
            84: read_share_group_state_response(body_version.as<s2>)
            85: write_share_group_state_response(body_version.as<s2>)
            86: delete_share_group_state_response(body_version.as<s2>)
            87: read_share_group_state_summary_response(body_version.as<s2>)
            88: streams_group_heartbeat_response(body_version.as<s2>)
            89: streams_group_describe_response(body_version.as<s2>)
            90: describe_share_group_offsets_response(body_version.as<s2>)
            91: alter_share_group_offsets_response(body_version.as<s2>)
            92: delete_share_group_offsets_response(body_version.as<s2>)
            93: streams_group_topology_description_update_response(body_version.as<s2>)
            94: unregister_controller_response(body_version.as<s2>)
        size-eos: true
    instances:
      first_versions:
        value: '[3, 4, 1, 0, 32767, 32767, 32767, 32767, 2, 1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 2, 1, 0, 0, 2, 0, 0, 0, 1, 0, 1, 1, 1, 1, 0, 1, 1, 0, 0, 1, 1, 1, 1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 2, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 1, 1, 1, 1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0]'
      last_versions:
        value: '[13, 18, 11, 13, -1, -1, -1, -1, 10, 10, 6, 9, 4, 5, 5, 6, 5, 1, 5, 7, 6, 2, 6, 4, 5, 4, 5, 2, 6, 3, 3, 3, 4, 2, 2, 5, 2, 3, 3, 2, 2, 3, 3, 2, 1, 1, 0, 0, 1, 1, 0, 0, 2, 1, 1, 2, 3, 2, 0, 1, 2, 0, 4, 2, 0, 0, 2, 0, 1, 1, 0, 0, 0, 0, 1, 0, 1, 1, 2, 2, 1, 0, 0, 0, 0, 1, 0, 1, 1, 1, 1, 0, 0, 0, 0]'
      first_flexible_versions:
        value: '[9, 12, 6, 9, 32767, 32767, 32767, 32767, 8, 6, 3, 6, 4, 4, 4, 5, 3, 32767, 3, 5, 4, 2, 2, 4, 3, 3, 3, 1, 3, 2, 2, 2, 4, 2, 2, 2, 2, 2, 2, 2, 2, 2, 2, 2, 1, 0, 0, 32767, 1, 1, 0, 0, 0, 1, 1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0]'
      is_known:
        value: api_key >= 0 and api_key <= 94
      first_version:
        value: first_versions[api_key]
        if: is_known
      last_version:
        value: last_versions[api_key]
        if: is_known
      first_flexible_version:
        value: first_flexible_versions[api_key]
        if: is_known
      header_version:
        value: 'api_key != 18 and (not is_known or api_version.as<s4> >= first_flexible_version.as<s4>) ? 1 : 0'
        doc: An ApiVersions response always has a v0 header, because the client does not know yet what the broker supports (KIP-511).
      api_versions_error:
        pos: 4
        type: s2
        if: api_key == 18
      body_version:
        value: 'api_key == 18 and api_versions_error == 35 ? (0).as<s4> : api_version.as<s4>'
        doc: A broker that does not support the version of an ApiVersions request answers in v0 with UNSUPPORTED_VERSION (KIP-511).
      is_supported:
        value: is_known and body_version.as<s4> >= first_version.as<s4> and body_version.as<s4> <= last_version.as<s4>
