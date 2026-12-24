"""Decompresses the records of a Kafka batch, for the second pass:

    batch = entry.body.content
    data = decompress(batch.compression.value, batch.compressed_records)
    records = Records(batch.num_records, KaitaiStream(BytesIO(data))).entries

A legacy message is the same, but its value holds other messages:

    messages = RecordBatches.from_bytes(decompress(message.compression.value, message.value.value)).entries

Not for LZ4 in format v0 (before Kafka 0.10): Kafka wrote a wrong checksum there (KAFKA-3160).

Needs cramjam (pip install cramjam), except for gzip.
"""

import gzip
import struct

import cramjam

XERIAL_MAGIC = b"\x82SNAPPY\0"
XERIAL_HEADER_SIZE = 16


def snappy(data):
    """Java clients split the data into blocks (xerial framing), other clients may not."""
    if not data.startswith(XERIAL_MAGIC):
        return bytes(cramjam.snappy.decompress_raw(data))
    out, at = bytearray(), XERIAL_HEADER_SIZE
    while at < len(data):
        (size,) = struct.unpack_from(">i", data, at)
        at += 4
        out += cramjam.snappy.decompress_raw(data[at : at + size])
        at += size
    return bytes(out)


CODECS = {
    1: gzip.decompress,
    2: snappy,
    3: lambda data: bytes(cramjam.lz4.decompress(data)),
    4: lambda data: bytes(cramjam.zstd.decompress(data)),
}


def decompress(codec, data):
    return CODECS[codec](data)
