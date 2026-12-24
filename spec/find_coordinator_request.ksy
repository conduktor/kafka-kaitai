# Generated from Apache Kafka 4.4.0, FindCoordinatorRequest.json. DO NOT EDIT.
meta:
  id: find_coordinator_request
  title: Kafka FindCoordinatorRequest
  license: Apache-2.0
  ks-version: "0.11"
  imports:
    - array_length
    - kafka_string
    - tagged_field
    - unsigned_varint
  endian: be
doc: |-
  Valid versions: 0-6.
  Flexible versions: 3+.

  Version 1 adds KeyType.

  Version 2 is the same as version 1.

  Version 3 is the first flexible version.

  Version 4 adds support for batching via CoordinatorKeys (KIP-699)

  Version 5 adds support for new error code TRANSACTION_ABORTABLE (KIP-890).

  Version 6 adds support for share groups (KIP-932).
  For key type SHARE (2), the coordinator key format is "groupId:topicId:partition".
params:
  - id: api_version
    type: s2
seq:
  - id: key
    -orig-id: Key
    type: kafka_string(api_version >= 3)
    if: api_version <= 3
    doc: The coordinator key.
  - id: key_type
    -orig-id: KeyType
    -default: "0"
    type: s1
    if: api_version >= 1
    doc: The coordinator key type. (group, transaction, share).
  - id: num_coordinator_keys
    type: array_length(true)
    if: api_version >= 4
  - id: coordinator_keys
    -orig-id: CoordinatorKeys
    type: kafka_string(true)
    repeat: expr
    repeat-expr: num_coordinator_keys.value
    if: api_version >= 4
    doc: The coordinator keys.
  - id: num_tagged_fields
    type: unsigned_varint
    if: api_version >= 3
  - id: tagged_fields
    type: tagged_field
    repeat: expr
    repeat-expr: num_tagged_fields.value
    if: api_version >= 3
