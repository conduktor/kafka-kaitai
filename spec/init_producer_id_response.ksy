# Generated from Apache Kafka 4.4.0, InitProducerIdResponse.json. DO NOT EDIT.
meta:
  id: init_producer_id_response
  title: Kafka InitProducerIdResponse
  license: Apache-2.0
  ks-version: "0.11"
  imports:
    - tagged_field
    - unsigned_varint
  endian: be
doc: |-
  Valid versions: 0-6.
  Flexible versions: 2+.

  Starting in version 1, on quota violation, brokers send out responses before throttling.

  Version 2 is the first flexible version.

  Version 3 is the same as version 2.

  Version 4 adds the support for new error code PRODUCER_FENCED.

  Version 5 adds support for new error code TRANSACTION_ABORTABLE (KIP-890).

  Version 6 adds support for 2PC (KIP-939).
params:
  - id: api_version
    type: s2
seq:
  - id: throttle_time_ms
    -orig-id: ThrottleTimeMs
    type: s4
    doc: The duration in milliseconds for which the request was throttled due to a quota violation, or zero if the request did not violate any quota.
  - id: error_code
    -orig-id: ErrorCode
    type: s2
    doc: The error code, or 0 if there was no error.
  - id: producer_id
    -orig-id: ProducerId
    -default: "-1"
    -entity-type: producerId
    type: s8
    doc: The current producer id.
  - id: producer_epoch
    -orig-id: ProducerEpoch
    type: s2
    doc: The current epoch associated with the producer id.
  - id: ongoing_txn_producer_id
    -orig-id: OngoingTxnProducerId
    -default: "-1"
    -entity-type: producerId
    type: s8
    if: api_version >= 6
    doc: The producer id for ongoing transaction when KeepPreparedTxn is used, -1 if there is no transaction ongoing.
  - id: ongoing_txn_producer_epoch
    -orig-id: OngoingTxnProducerEpoch
    -default: "-1"
    type: s2
    if: api_version >= 6
    doc: The epoch associated with the  producer id for ongoing transaction when KeepPreparedTxn is used, -1 if there is no transaction ongoing.
  - id: num_tagged_fields
    type: unsigned_varint
    if: api_version >= 2
  - id: tagged_fields
    type: tagged_field
    repeat: expr
    repeat-expr: num_tagged_fields.value
    if: api_version >= 2
