package io.conduktor.kaitai;

import java.nio.ByteBuffer;
import java.util.Random;
import java.util.TreeMap;
import org.apache.kafka.common.Uuid;
import org.apache.kafka.common.protocol.types.BoundField;
import org.apache.kafka.common.protocol.types.RawTaggedField;
import org.apache.kafka.common.protocol.types.Schema;
import org.apache.kafka.common.protocol.types.Struct;
import org.apache.kafka.common.protocol.types.TaggedFields;
import org.apache.kafka.common.protocol.types.Type;

/** Builds values for the schemas that Kafka publishes for each version of its messages. */
final class RandomMessage {

    enum Shape {
        /** Every array has elements, every tag is present, nothing is null. */
        FULL,
        /** Whatever can be null is, the other arrays are empty and there is no tag. */
        EMPTY,
        /** Each choice is random. */
        MIXED
    }

    /** Far above the tags that Kafka defines. */
    static final int UNKNOWN_TAG = 1000;

    private final Random random;
    private final Shape shape;

    RandomMessage(Random random, Shape shape) {
        this.random = random;
        this.shape = shape;
    }

    private boolean pick() {
        return shape == Shape.FULL || shape == Shape.MIXED && random.nextBoolean();
    }

    Struct struct(Schema schema) {
        var struct = new Struct(schema);
        for (BoundField field : schema.fields()) {
            struct.set(field, value(field.def.type));
        }
        return struct;
    }

    private Object value(Type type) {
        if (type.isNullable() && !pick()) {
            return null;
        }
        if (type instanceof Schema schema) {
            return struct(schema);
        }
        if (type instanceof TaggedFields tags) {
            return tags(tags);
        }
        if (type.isArray()) {
            var array = new Object[pick() ? 1 + random.nextInt(3) : 0];
            for (int i = 0; i < array.length; i++) {
                array[i] = value(type.arrayElementType().orElseThrow());
            }
            return array;
        }
        return switch (type.toString()) {
            case "BOOLEAN" -> random.nextBoolean();
            case "INT8" -> (byte) random.nextInt();
            case "INT16" -> (short) random.nextInt();
            case "UINT16" -> random.nextInt(1 << 16);
            case "INT32" -> random.nextInt();
            case "UINT32" -> random.nextLong(1L << 32);
            case "INT64" -> random.nextLong();
            case "FLOAT64" -> random.nextGaussian();
            case "UUID" -> new Uuid(random.nextLong(), random.nextLong());
            case "STRING", "NULLABLE_STRING", "COMPACT_STRING", "COMPACT_NULLABLE_STRING" -> string();
            case "BYTES", "NULLABLE_BYTES", "COMPACT_BYTES", "COMPACT_NULLABLE_BYTES" -> ByteBuffer.wrap(bytes());
            case "RECORDS", "NULLABLE_RECORDS", "COMPACT_RECORDS", "COMPACT_NULLABLE_RECORDS" ->
                RecordSamples.random(random);
            default -> throw new IllegalStateException("no value for type " + type);
        };
    }

    private TreeMap<Integer, Object> tags(TaggedFields tags) {
        var values = new TreeMap<Integer, Object>();
        tags.fields().forEach((tag, field) -> {
            if (pick()) {
                values.put(tag, value(field.type));
            }
        });
        if (pick()) {
            values.put(UNKNOWN_TAG, new RawTaggedField(UNKNOWN_TAG, bytes()));
        }
        return values;
    }

    /** Lengths around 127, where a varint takes a second byte, and multi-byte characters. */
    private String string() {
        return "é".repeat(random.nextInt(3)) + "k".repeat(length());
    }

    private byte[] bytes() {
        var bytes = new byte[length()];
        random.nextBytes(bytes);
        return bytes;
    }

    private int length() {
        return random.nextInt(5) == 0 ? 120 + random.nextInt(20) : random.nextInt(12);
    }
}
