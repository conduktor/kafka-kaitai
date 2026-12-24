meta:
  id: varint
  title: Kafka VARINT and VARLONG
  license: Apache-2.0
  ks-version: '0.11'
  endian: be
doc: |
  Signed integer, zigzag then base 128, least significant group first: up to 5 bytes for a
  VARINT, 10 for a VARLONG.
  The magnitude is computed without its sign bit, so that no step exceeds a signed 64-bit integer.
  Every step is cast to s8, because some targets compute untyped expressions on 32 bits.
seq:
  - id: groups
    type: u1
    repeat: until
    repeat-until: _ < 128 or groups.size == 10
instances:
  magnitude:
    value: >-
      (((((((((((groups[0] & 127) >> 1).as<s8>
      + (groups.size > 1 ? ((groups[1] & 127).as<s8> * (64).as<s8>).as<s8> : (0).as<s8>)).as<s8>
      + (groups.size > 2 ? ((groups[2] & 127).as<s8> * (8192).as<s8>).as<s8> : (0).as<s8>)).as<s8>
      + (groups.size > 3 ? ((groups[3] & 127).as<s8> * (1048576).as<s8>).as<s8> : (0).as<s8>)).as<s8>
      + (groups.size > 4 ? ((groups[4] & 127).as<s8> * (134217728).as<s8>).as<s8> : (0).as<s8>)).as<s8>
      + (groups.size > 5 ? ((groups[5] & 127).as<s8> * (17179869184).as<s8>).as<s8> : (0).as<s8>)).as<s8>
      + (groups.size > 6 ? ((groups[6] & 127).as<s8> * (2199023255552).as<s8>).as<s8> : (0).as<s8>)).as<s8>
      + (groups.size > 7 ? ((groups[7] & 127).as<s8> * (281474976710656).as<s8>).as<s8> : (0).as<s8>)).as<s8>
      + (groups.size > 8 ? ((groups[8] & 127).as<s8> * (36028797018963968).as<s8>).as<s8> : (0).as<s8>)).as<s8>
      + (groups.size > 9 ? ((groups[9] & 1).as<s8> * (4611686018427387904).as<s8>).as<s8> : (0).as<s8>)).as<s8>
  value:
    value: '(groups[0] & 1) == 0 ? magnitude : (-magnitude - (1).as<s8>).as<s8>'
