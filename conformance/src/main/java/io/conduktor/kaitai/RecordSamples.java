package io.conduktor.kaitai;

import static java.nio.charset.StandardCharsets.UTF_8;

import com.fasterxml.jackson.databind.JsonNode;
import com.fasterxml.jackson.databind.node.ArrayNode;
import com.fasterxml.jackson.databind.node.JsonNodeFactory;
import com.fasterxml.jackson.databind.node.ObjectNode;
import java.nio.ByteBuffer;
import java.util.ArrayList;
import java.util.List;
import java.util.Random;
import java.util.stream.LongStream;
import org.apache.kafka.common.compress.Compression;
import org.apache.kafka.common.header.Header;
import org.apache.kafka.common.header.internals.RecordHeader;
import org.apache.kafka.common.record.TimestampType;
import org.apache.kafka.common.record.internal.CompressionType;
import org.apache.kafka.common.record.internal.ControlRecordType;
import org.apache.kafka.common.record.internal.EndTransactionMarker;
import org.apache.kafka.common.record.internal.MemoryRecords;
import org.apache.kafka.common.record.internal.Record;
import org.apache.kafka.common.record.internal.RecordBatch;
import org.apache.kafka.common.record.internal.SimpleRecord;
import org.apache.kafka.common.utils.Utils;

/** Record batches of every format, and what Kafka reads from them. */
final class RecordSamples {

    private static final long NOW = 1_760_000_000_000L;

    private static final List<MemoryRecords> COMPLETE = complete();

    private RecordSamples() {}

    static MemoryRecords random(Random random) {
        return COMPLETE.get(random.nextInt(COMPLETE.size()));
    }

    static List<MemoryRecords> all() {
        return COMPLETE;
    }

    /** Two batches, with the second one cut at various places like a Fetch response does. */
    static List<MemoryRecords> truncated() {
        var whole = concat(
            MemoryRecords.withRecords(Compression.NONE, records()),
            MemoryRecords.withRecords(3L, Compression.NONE, records()));
        int first = whole.batches().iterator().next().sizeInBytes();
        var samples = new ArrayList<MemoryRecords>();
        for (int kept : new int[] {1, 8, 11, 12, 16, 17, 61, whole.sizeInBytes() - first - 1}) {
            samples.add(MemoryRecords.readableRecords(whole.buffer().duplicate().limit(first + kept).slice()));
        }
        return samples;
    }

    private static List<MemoryRecords> complete() {
        var samples = new ArrayList<MemoryRecords>();
        samples.add(MemoryRecords.EMPTY);
        for (CompressionType type : CompressionType.values()) {
            Compression compression = Compression.of(type).build();
            samples.add(MemoryRecords.withRecords(compression, records()));
            if (type != CompressionType.ZSTD) { // Never supported by the old formats.
                samples.add(MemoryRecords.withRecords(RecordBatch.MAGIC_VALUE_V1, compression, legacyRecords()));
                samples.add(MemoryRecords.withRecords(RecordBatch.MAGIC_VALUE_V0, compression, legacyRecords()));
            }
        }
        samples.add(MemoryRecords.withTransactionalRecords(Compression.NONE, 1L << 40, (short) 7, 42, records()));
        samples.add(MemoryRecords.withRecords(
            RecordBatch.MAGIC_VALUE_V2, 9L, Compression.NONE, TimestampType.LOG_APPEND_TIME, records()));
        samples.add(MemoryRecords.withEndTransactionMarker(
            12L, NOW, 3, 99L, (short) 1, new EndTransactionMarker(ControlRecordType.COMMIT, 5)));
        samples.add(MemoryRecords.withRecords(Compression.NONE, extremeTimestamps()));
        samples.add(concat(samples.get(1), samples.get(samples.size() - 2), samples.get(1)));
        return samples;
    }

    private static SimpleRecord[] records() {
        Header[] headers = {new RecordHeader("trace", "é".getBytes(UTF_8)), new RecordHeader("none", (byte[]) null)};
        return new SimpleRecord[] {
            new SimpleRecord(NOW, "key".getBytes(UTF_8), "value".getBytes(UTF_8), headers),
            new SimpleRecord(NOW - 100, null, new byte[200]),
            new SimpleRecord(NOW + 86_400_000, new byte[0], null),
        };
    }

    private static SimpleRecord[] legacyRecords() {
        return new SimpleRecord[] {
            new SimpleRecord(NOW, "key".getBytes(UTF_8), "value".getBytes(UTF_8)),
            new SimpleRecord(NOW, null, new byte[200]),
            new SimpleRecord(NOW, new byte[0], null),
        };
    }

    /** Timestamp deltas that need every byte of a varlong. */
    private static SimpleRecord[] extremeTimestamps() {
        return LongStream.of(0, Long.MAX_VALUE, 1L << 62, 1L << 35, 63, 64)
            .mapToObj(timestamp -> new SimpleRecord(timestamp, new byte[0]))
            .toArray(SimpleRecord[]::new);
    }

    private static MemoryRecords concat(MemoryRecords... parts) {
        int size = 0;
        for (MemoryRecords part : parts) {
            size += part.sizeInBytes();
        }
        var buffer = ByteBuffer.allocate(size);
        for (MemoryRecords part : parts) {
            buffer.put(part.buffer());
        }
        return MemoryRecords.readableRecords(buffer.flip());
    }

    static JsonNode describe(MemoryRecords records) {
        ArrayNode batches = JsonNodeFactory.instance.arrayNode();
        int read = 0;
        for (RecordBatch batch : records.batches()) {
            read += batch.sizeInBytes();
            batches.add(describe(batch));
        }
        ObjectNode node = JsonNodeFactory.instance.objectNode();
        node.set("batches", batches);
        return node.put("truncatedBytes", records.sizeInBytes() - read);
    }

    private static ObjectNode describe(RecordBatch batch) {
        ObjectNode node = JsonNodeFactory.instance.objectNode();
        boolean isV2 = batch.magic() == RecordBatch.MAGIC_VALUE_V2;
        node.put("magic", batch.magic());
        node.put("compression", batch.compressionType().id);
        node.put("checksum", ((Number) batch.checksum()).longValue());
        node.put("logAppendTime", batch.timestampType() == TimestampType.LOG_APPEND_TIME);
        if (isV2) {
            node.put("baseOffset", batch.baseOffset());
            node.put("lastOffset", batch.lastOffset());
            node.put("maxTimestamp", batch.maxTimestamp());
            node.put("partitionLeaderEpoch", batch.partitionLeaderEpoch());
            node.put("producerId", batch.producerId());
            node.put("producerEpoch", batch.producerEpoch());
            node.put("baseSequence", batch.baseSequence());
            node.put("transactional", batch.isTransactional());
            node.put("control", batch.isControlBatch());
            node.put("count", batch.countOrNull());
        }
        if (!batch.isCompressed()) {
            ArrayNode records = node.putArray("records");
            for (Record record : batch) {
                ObjectNode r = records.addObject();
                r.put("offset", record.offset());
                // The batch overrides the timestamps of its records in that case.
                if (batch.timestampType() != TimestampType.LOG_APPEND_TIME) {
                    r.put("timestamp", record.timestamp());
                }
                r.put("key", bytes(record.key()));
                r.put("value", bytes(record.value()));
                ArrayNode headers = r.putArray("headers");
                for (Header header : record.headers()) {
                    headers.addArray().add(header.key()).add(header.value());
                }
            }
        }
        return node;
    }

    private static byte[] bytes(ByteBuffer buffer) {
        return buffer == null ? null : Utils.toArray(buffer);
    }
}
