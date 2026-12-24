# Generated from Apache Kafka 4.4.0. DO NOT EDIT.
meta:
  id: kafka_request
  title: Kafka request
  license: Apache-2.0
  ks-version: "0.11"
  imports:
    - request_header
    - produce_request
    - fetch_request
    - list_offsets_request
    - metadata_request
    - offset_commit_request
    - offset_fetch_request
    - find_coordinator_request
    - join_group_request
    - heartbeat_request
    - leave_group_request
    - sync_group_request
    - describe_groups_request
    - list_groups_request
    - sasl_handshake_request
    - api_versions_request
    - create_topics_request
    - delete_topics_request
    - delete_records_request
    - init_producer_id_request
    - offset_for_leader_epoch_request
    - add_partitions_to_txn_request
    - add_offsets_to_txn_request
    - end_txn_request
    - write_txn_markers_request
    - txn_offset_commit_request
    - describe_acls_request
    - create_acls_request
    - delete_acls_request
    - describe_configs_request
    - alter_configs_request
    - alter_replica_log_dirs_request
    - describe_log_dirs_request
    - sasl_authenticate_request
    - create_partitions_request
    - create_delegation_token_request
    - renew_delegation_token_request
    - expire_delegation_token_request
    - describe_delegation_token_request
    - delete_groups_request
    - elect_leaders_request
    - incremental_alter_configs_request
    - alter_partition_reassignments_request
    - list_partition_reassignments_request
    - offset_delete_request
    - describe_client_quotas_request
    - alter_client_quotas_request
    - describe_user_scram_credentials_request
    - alter_user_scram_credentials_request
    - vote_request
    - begin_quorum_epoch_request
    - end_quorum_epoch_request
    - describe_quorum_request
    - alter_partition_request
    - update_features_request
    - envelope_request
    - fetch_snapshot_request
    - describe_cluster_request
    - describe_producers_request
    - broker_registration_request
    - broker_heartbeat_request
    - unregister_broker_request
    - describe_transactions_request
    - list_transactions_request
    - allocate_producer_ids_request
    - consumer_group_heartbeat_request
    - consumer_group_describe_request
    - controller_registration_request
    - get_telemetry_subscriptions_request
    - push_telemetry_request
    - assign_replicas_to_dirs_request
    - list_config_resources_request
    - describe_topic_partitions_request
    - share_group_heartbeat_request
    - share_group_describe_request
    - share_fetch_request
    - share_acknowledge_request
    - add_raft_voter_request
    - remove_raft_voter_request
    - update_raft_voter_request
    - initialize_share_group_state_request
    - read_share_group_state_request
    - write_share_group_state_request
    - delete_share_group_state_request
    - read_share_group_state_summary_request
    - streams_group_heartbeat_request
    - streams_group_describe_request
    - describe_share_group_offsets_request
    - alter_share_group_offsets_request
    - delete_share_group_offsets_request
    - streams_group_topology_description_update_request
    - unregister_controller_request
  endian: be
doc: |-
  A Kafka request as sent on the wire: its size, its header, then its body.
  The body stays raw bytes when this Kafka release does not support the API key or its version.
seq:
  - id: len_message
    type: s4
  - id: message
    type: request
    size: len_message
types:
  request:
    seq:
      - id: header
        type: request_header(header_version.as<s2>)
      - id: body
        type:
          switch-on: 'is_supported ? api_key.as<s4> : (-1).as<s4>'
          cases:
            0: produce_request(api_version)
            1: fetch_request(api_version)
            2: list_offsets_request(api_version)
            3: metadata_request(api_version)
            8: offset_commit_request(api_version)
            9: offset_fetch_request(api_version)
            10: find_coordinator_request(api_version)
            11: join_group_request(api_version)
            12: heartbeat_request(api_version)
            13: leave_group_request(api_version)
            14: sync_group_request(api_version)
            15: describe_groups_request(api_version)
            16: list_groups_request(api_version)
            17: sasl_handshake_request(api_version)
            18: api_versions_request(api_version)
            19: create_topics_request(api_version)
            20: delete_topics_request(api_version)
            21: delete_records_request(api_version)
            22: init_producer_id_request(api_version)
            23: offset_for_leader_epoch_request(api_version)
            24: add_partitions_to_txn_request(api_version)
            25: add_offsets_to_txn_request(api_version)
            26: end_txn_request(api_version)
            27: write_txn_markers_request(api_version)
            28: txn_offset_commit_request(api_version)
            29: describe_acls_request(api_version)
            30: create_acls_request(api_version)
            31: delete_acls_request(api_version)
            32: describe_configs_request(api_version)
            33: alter_configs_request(api_version)
            34: alter_replica_log_dirs_request(api_version)
            35: describe_log_dirs_request(api_version)
            36: sasl_authenticate_request(api_version)
            37: create_partitions_request(api_version)
            38: create_delegation_token_request(api_version)
            39: renew_delegation_token_request(api_version)
            40: expire_delegation_token_request(api_version)
            41: describe_delegation_token_request(api_version)
            42: delete_groups_request(api_version)
            43: elect_leaders_request(api_version)
            44: incremental_alter_configs_request(api_version)
            45: alter_partition_reassignments_request(api_version)
            46: list_partition_reassignments_request(api_version)
            47: offset_delete_request(api_version)
            48: describe_client_quotas_request(api_version)
            49: alter_client_quotas_request(api_version)
            50: describe_user_scram_credentials_request(api_version)
            51: alter_user_scram_credentials_request(api_version)
            52: vote_request(api_version)
            53: begin_quorum_epoch_request(api_version)
            54: end_quorum_epoch_request(api_version)
            55: describe_quorum_request(api_version)
            56: alter_partition_request(api_version)
            57: update_features_request(api_version)
            58: envelope_request(api_version)
            59: fetch_snapshot_request(api_version)
            60: describe_cluster_request(api_version)
            61: describe_producers_request(api_version)
            62: broker_registration_request(api_version)
            63: broker_heartbeat_request(api_version)
            64: unregister_broker_request(api_version)
            65: describe_transactions_request(api_version)
            66: list_transactions_request(api_version)
            67: allocate_producer_ids_request(api_version)
            68: consumer_group_heartbeat_request(api_version)
            69: consumer_group_describe_request(api_version)
            70: controller_registration_request(api_version)
            71: get_telemetry_subscriptions_request(api_version)
            72: push_telemetry_request(api_version)
            73: assign_replicas_to_dirs_request(api_version)
            74: list_config_resources_request(api_version)
            75: describe_topic_partitions_request(api_version)
            76: share_group_heartbeat_request(api_version)
            77: share_group_describe_request(api_version)
            78: share_fetch_request(api_version)
            79: share_acknowledge_request(api_version)
            80: add_raft_voter_request(api_version)
            81: remove_raft_voter_request(api_version)
            82: update_raft_voter_request(api_version)
            83: initialize_share_group_state_request(api_version)
            84: read_share_group_state_request(api_version)
            85: write_share_group_state_request(api_version)
            86: delete_share_group_state_request(api_version)
            87: read_share_group_state_summary_request(api_version)
            88: streams_group_heartbeat_request(api_version)
            89: streams_group_describe_request(api_version)
            90: describe_share_group_offsets_request(api_version)
            91: alter_share_group_offsets_request(api_version)
            92: delete_share_group_offsets_request(api_version)
            93: streams_group_topology_description_update_request(api_version)
            94: unregister_controller_request(api_version)
        size-eos: true
    instances:
      api_key:
        pos: 0
        type: s2
      api_version:
        pos: 2
        type: s2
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
        value: 'not is_known or api_version.as<s4> >= first_flexible_version.as<s4> ? 2 : 1'
      is_supported:
        value: is_known and api_version.as<s4> >= first_version.as<s4> and api_version.as<s4> <= last_version.as<s4>
