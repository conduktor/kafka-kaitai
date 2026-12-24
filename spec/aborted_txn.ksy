# Generated from Apache Kafka 4.4.0, AbortedTxn.json. DO NOT EDIT.
meta:
  id: aborted_txn
  title: Kafka AbortedTxn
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
  - id: producer_id
    -orig-id: ProducerId
    type: s8
    doc: The producer id associated with the aborted transaction
  - id: first_offset
    -orig-id: FirstOffset
    type: s8
    doc: The first offset in the aborted transaction
  - id: last_offset
    -orig-id: LastOffset
    type: s8
    doc: The last offset in the aborted transaction
  - id: last_stable_offset
    -orig-id: LastStableOffset
    type: s8
    doc: The last stable offset at the time the transaction was aborted
