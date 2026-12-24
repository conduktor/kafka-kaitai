// Exact 64-bit integers in JavaScript. Without this, the Kaitai runtime rounds those above 2^53.
const { KaitaiStream } = require("kaitai-struct");

// Every int64 field becomes a BigInt.
KaitaiStream.prototype.readS8be = function () {
  const high = this.readS4be();
  return (BigInt(high) << 32n) | BigInt(this.readU4be());
};

// The value of a varint is computed, not read: use exact(record.timestampDelta) instead of .value.
exports.exact = ({ groups }) => {
  const zigzag = groups.reduce((sum, group, i) => sum | (BigInt(group & 127) << BigInt(7 * i)), 0n);
  return (zigzag >> 1n) ^ -(zigzag & 1n);
};
