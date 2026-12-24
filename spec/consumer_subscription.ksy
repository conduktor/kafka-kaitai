# Generated from Apache Kafka 4.4.0, ConsumerProtocolSubscription.json. DO NOT EDIT.
meta:
  id: consumer_subscription
  title: Kafka ConsumerProtocolSubscription with its version
  license: Apache-2.0
  ks-version: "0.11"
  imports:
    - consumer_protocol_subscription
  endian: be
doc: |-
  Only for a group whose protocol type is "consumer": Kafka Connect and others put their own format in the same fields.
  A newer version may leave unread bytes at the end.
seq:
  - id: version
    type: s2
  - id: content
    type: consumer_protocol_subscription(known_version.as<s2>)
instances:
  known_version:
    value: 'version > 3 ? (3).as<s4> : version.as<s4>'
