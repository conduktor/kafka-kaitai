# Generated from Apache Kafka 4.4.0, EndTxnMarker.json. DO NOT EDIT.
meta:
  id: end_txn_marker
  title: Kafka EndTxnMarker
  license: Apache-2.0
  ks-version: "0.11"
  endian: be
doc: |-
  Valid versions: 0.
  Flexible versions: none.
params:
  - id: api_version
    type: s2
seq:
  - id: coordinator_epoch
    -orig-id: CoordinatorEpoch
    type: s4
    doc: The coordinator epoch when appending the record
