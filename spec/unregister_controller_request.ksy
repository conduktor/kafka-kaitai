# Generated from Apache Kafka 4.4.0, UnregisterControllerRequest.json. DO NOT EDIT.
meta:
  id: unregister_controller_request
  title: Kafka UnregisterControllerRequest
  license: Apache-2.0
  ks-version: "0.11"
  imports:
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
  - id: controller_id
    -orig-id: ControllerId
    type: s4
    doc: The controller ID to unregister.
  - id: num_tagged_fields
    type: unsigned_varint
  - id: tagged_fields
    type: tagged_field
    repeat: expr
    repeat-expr: num_tagged_fields.value
