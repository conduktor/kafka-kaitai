# Generated from Apache Kafka 4.4.0, AddOffsetsToTxnResponse.json. DO NOT EDIT.
meta:
  id: add_offsets_to_txn_response
  title: Kafka AddOffsetsToTxnResponse
  license: Apache-2.0
  ks-version: "0.11"
  imports:
    - tagged_field
    - unsigned_varint
  endian: be
doc: |-
  Valid versions: 0-4.
  Flexible versions: 3+.

  Starting in version 1, on quota violation brokers send out responses before throttling.

  Version 2 adds the support for new error code PRODUCER_FENCED.

  Version 3 enables flexible versions.

  Version 4 adds support for new error code TRANSACTION_ABORTABLE (KIP-890).
params:
  - id: api_version
    type: s2
seq:
  - id: throttle_time_ms
    -orig-id: ThrottleTimeMs
    type: s4
    doc: Duration in milliseconds for which the request was throttled due to a quota violation, or zero if the request did not violate any quota.
  - id: error_code
    -orig-id: ErrorCode
    type: s2
    doc: The response error code, or 0 if there was no error.
  - id: num_tagged_fields
    type: unsigned_varint
    if: api_version >= 3
  - id: tagged_fields
    type: tagged_field
    repeat: expr
    repeat-expr: num_tagged_fields.value
    if: api_version >= 3
