meta:
  id: unsigned_varint
  title: Kafka UNSIGNED_VARINT
  license: Apache-2.0
  ks-version: '0.11'
  endian: be
doc: |
  Unsigned 32-bit integer in base 128, least significant group first, 1 to 5 bytes.
  Kafka rejects a fifth byte above 15; this spec ignores its extra bits.
  Every step is cast to s8, because some targets compute untyped expressions on 32 bits.
seq:
  - id: groups
    type: u1
    repeat: until
    repeat-until: _ < 128 or groups.size == 5
instances:
  value:
    value: >-
      (((((groups[0] & 127).as<s8>
      + (groups.size > 1 ? ((groups[1] & 127).as<s8> * (128).as<s8>).as<s8> : (0).as<s8>)).as<s8>
      + (groups.size > 2 ? ((groups[2] & 127).as<s8> * (16384).as<s8>).as<s8> : (0).as<s8>)).as<s8>
      + (groups.size > 3 ? ((groups[3] & 127).as<s8> * (2097152).as<s8>).as<s8> : (0).as<s8>)).as<s8>
      + (groups.size > 4 ? ((groups[4] & 15).as<s8> * (268435456).as<s8>).as<s8> : (0).as<s8>)).as<s8>
