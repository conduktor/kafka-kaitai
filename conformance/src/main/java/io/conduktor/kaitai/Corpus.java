package io.conduktor.kaitai;

import com.fasterxml.jackson.core.json.JsonReadFeature;
import com.fasterxml.jackson.databind.JsonNode;
import com.fasterxml.jackson.databind.ObjectMapper;
import com.fasterxml.jackson.databind.json.JsonMapper;
import com.fasterxml.jackson.databind.node.JsonNodeFactory;
import com.fasterxml.jackson.databind.node.ObjectNode;
import java.io.BufferedWriter;
import java.io.IOException;
import java.net.JarURLConnection;
import java.nio.ByteBuffer;
import java.nio.file.Files;
import java.nio.file.Path;
import java.util.ArrayList;
import java.util.List;
import java.util.Random;
import org.apache.kafka.clients.consumer.internals.ConsumerProtocol;
import org.apache.kafka.common.message.ApiMessageType;
import org.apache.kafka.common.message.ApiVersionsResponseData;
import org.apache.kafka.common.message.RequestHeaderData;
import org.apache.kafka.common.message.ResponseHeaderData;
import org.apache.kafka.common.protocol.ByteBufferAccessor;
import org.apache.kafka.common.protocol.Errors;
import org.apache.kafka.common.protocol.Message;
import org.apache.kafka.common.protocol.MessageUtil;
import org.apache.kafka.common.protocol.types.Schema;
import org.apache.kafka.common.record.internal.MemoryRecords;
import org.apache.kafka.common.requests.RequestUtils;
import org.apache.kafka.common.utils.Utils;

/**
 * Writes the messages that check.py then reads with the generated specs. Kafka's own classes write
 * the bytes and tell what they mean, so nothing here depends on the generator.
 *
 * <p>One JSON object per line: the spec, its parameters, the bytes, and the expected content.
 */
public final class Corpus {

    private static final ObjectMapper JSON =
        JsonMapper.builder().enable(JsonReadFeature.ALLOW_JAVA_COMMENTS).build();
    private static final String MESSAGE_PACKAGE = "org.apache.kafka.common.message.";
    private static final int MIXED_SAMPLES = 4;

    private final Random random = new Random(42);
    private final BufferedWriter out;

    private Corpus(BufferedWriter out) {
        this.out = out;
    }

    public static void main(String[] args) throws Exception {
        try (BufferedWriter out = Files.newBufferedWriter(Path.of(args[0]))) {
            var corpus = new Corpus(out);
            corpus.messages();
            corpus.requests();
            corpus.responses();
            corpus.records();
            corpus.consumerMetadata();
        }
    }

    /** Every version of every message that kafka-clients defines. */
    private void messages() throws Exception {
        for (JsonNode definition : definitions()) {
            if (definition.get("validVersions").asText().equals("none")) {
                continue;
            }
            String name = definition.get("name").asText();
            Class<?> type = dataClass(name, definition.get("type").asText());
            var schemas = (Schema[]) type.getField("SCHEMAS").get(null);
            for (short v = type.getField("LOWEST_SUPPORTED_VERSION").getShort(null); v < schemas.length; v++) {
                var shapes = new ArrayList<>(List.of(RandomMessage.Shape.FULL, RandomMessage.Shape.EMPTY));
                for (int i = 0; i < MIXED_SAMPLES; i++) {
                    shapes.add(RandomMessage.Shape.MIXED);
                }
                for (RandomMessage.Shape shape : shapes) {
                    Message message = random(type, schemas[v], v, shape);
                    write(name, List.of((int) v), MessageUtil.toByteBufferAccessor(message, v).buffer(), toJson(message, v));
                }
            }
        }
    }

    private void requests() throws Exception {
        for (ApiMessageType api : ApiMessageType.values()) {
            for (short v = api.lowestSupportedVersion(); v <= api.highestSupportedVersion(true); v++) {
                Message body = random(api.newRequest().getClass(), api.requestSchemas()[v], v, RandomMessage.Shape.FULL);
                request(api.apiKey(), v, api.requestHeaderVersion(v), body, v, toJson(body, v));
            }
        }
        // What this release cannot read stays raw.
        short future = (short) (ApiMessageType.API_VERSIONS.highestSupportedVersion(true) + 1);
        Message body = ApiMessageType.API_VERSIONS.newRequest();
        request(ApiMessageType.API_VERSIONS.apiKey(), future, (short) 2, body, (short) 3, null);
        request(Short.MAX_VALUE, (short) 0, (short) 2, body, (short) 3, null);
    }

    private void request(short key, short version, short headerVersion, Message body, short bodyVersion, JsonNode expected)
        throws Exception {
        var header = new RequestHeaderData()
            .setRequestApiKey(key)
            .setRequestApiVersion(version)
            .setCorrelationId(random.nextInt())
            .setClientId(random.nextInt(4) == 0 ? null : "client");
        envelope("KafkaRequest", List.of(), header, headerVersion, body, bodyVersion, expected);
    }

    private void responses() throws Exception {
        for (ApiMessageType api : ApiMessageType.values()) {
            for (short v = api.lowestSupportedVersion(); v <= api.highestSupportedVersion(true); v++) {
                Message body = random(api.newResponse().getClass(), api.responseSchemas()[v], v, RandomMessage.Shape.FULL);
                response(api.apiKey(), v, api.responseHeaderVersion(v), body, v, toJson(body, v));
            }
        }
        // The answer of a broker that does not support the version of an ApiVersions request (KIP-511).
        var unsupported = new ApiVersionsResponseData().setErrorCode(Errors.UNSUPPORTED_VERSION.code());
        short newest = ApiMessageType.API_VERSIONS.highestSupportedVersion(true);
        for (short v : new short[] {newest, (short) (newest + 1)}) {
            response(ApiMessageType.API_VERSIONS.apiKey(), v, (short) 0, unsupported, (short) 0, toJson(unsupported, (short) 0));
        }
        response(Short.MAX_VALUE, (short) 0, (short) 1, unsupported, (short) 0, null);
    }

    private void response(short key, short version, short headerVersion, Message body, short bodyVersion, JsonNode expected)
        throws Exception {
        var header = new ResponseHeaderData().setCorrelationId(random.nextInt());
        envelope("KafkaResponse", List.of((int) key, (int) version), header, headerVersion, body, bodyVersion, expected);
    }

    private void envelope(
        String spec, List<Integer> params, Message header, short headerVersion, Message body, short bodyVersion, JsonNode expected)
        throws Exception {
        ByteBuffer message = RequestUtils.serialize(header, headerVersion, body, bodyVersion);
        ByteBuffer frame = ByteBuffer.allocate(4 + message.remaining());
        frame.putInt(message.remaining()).put(message).flip();
        ObjectNode content = JsonNodeFactory.instance.objectNode();
        content.set("header", toJson(header, headerVersion));
        content.set("body", expected);
        write(spec, params, frame, content);
    }

    private void records() throws IOException {
        var samples = new ArrayList<>(RecordSamples.all());
        samples.addAll(RecordSamples.truncated());
        for (MemoryRecords records : samples) {
            write("RecordBatches", List.of(), records.buffer(), RecordSamples.describe(records));
        }
    }

    /** What a consumer puts in the bytes fields of JoinGroup and SyncGroup. */
    private void consumerMetadata() throws Exception {
        for (String name : List.of("Subscription", "Assignment")) {
            Class<?> type = dataClass("ConsumerProtocol" + name, "data");
            var schemas = (Schema[]) type.getField("SCHEMAS").get(null);
            for (short v = 0; v < schemas.length; v++) {
                consumerMetadata(name, v, random(type, schemas[v], v, RandomMessage.Shape.FULL), v);
            }
            short last = (short) (schemas.length - 1);
            consumerMetadata(name, last, random(type, schemas[last], last, RandomMessage.Shape.EMPTY), (short) (last + 1));
        }
    }

    private void consumerMetadata(String name, short version, Message message, short announcedVersion) throws Exception {
        ByteBuffer bytes = MessageUtil.toVersionPrefixedByteBuffer(version, message).putShort(0, announcedVersion);
        // Kafka must accept the version too: it reads one that it does not know as the last one it knows.
        Object read = ConsumerProtocol.class
            .getMethod("deserializeConsumerProtocol" + name, ByteBuffer.class)
            .invoke(null, bytes.duplicate());
        if (!read.equals(message)) {
            throw new IllegalStateException(name + " v" + announcedVersion + " is read as " + read);
        }
        ObjectNode expected = JsonNodeFactory.instance.objectNode().put("version", announcedVersion);
        expected.set("content", toJson(message, version));
        write("Consumer" + name, List.of(), bytes, expected);
    }

    /** Writes a random struct, then lets the generated Kafka class read it. */
    private Message random(Class<?> type, Schema schema, short version, RandomMessage.Shape shape) throws Exception {
        var struct = new RandomMessage(random, shape).struct(schema);
        var buffer = ByteBuffer.allocate(schema.sizeOf(struct));
        schema.write(buffer, struct);
        var message = (Message) type.getConstructor().newInstance();
        message.read(new ByteBufferAccessor(buffer.flip()), version);
        if (buffer.hasRemaining()) {
            throw new IllegalStateException(type + " v" + version + " left " + buffer.remaining() + " bytes unread");
        }
        return message;
    }

    private static JsonNode toJson(Message message, short version) throws ReflectiveOperationException {
        Class<?> type = message.getClass();
        return (JsonNode) Class.forName(type.getName() + "JsonConverter")
            .getMethod("write", type, short.class, boolean.class)
            .invoke(null, message, version, false);
    }

    private static Class<?> dataClass(String name, String type) throws ClassNotFoundException {
        return Class.forName(MESSAGE_PACKAGE + name + (type.equals("data") ? "" : "Data"));
    }

    private static List<JsonNode> definitions() throws IOException {
        var connection = (JarURLConnection) Corpus.class.getClassLoader().getResource("common/message").openConnection();
        var definitions = new ArrayList<JsonNode>();
        try (var jar = connection.getJarFile()) {
            for (var entry : jar.stream().filter(e -> e.getName().matches("common/message/.*\\.json")).toList()) {
                definitions.add(JSON.readTree(jar.getInputStream(entry)));
            }
        }
        return definitions;
    }

    private void write(String spec, List<Integer> params, ByteBuffer bytes, JsonNode expected) throws IOException {
        ObjectNode line = JsonNodeFactory.instance.objectNode();
        line.put("spec", spec);
        line.set("params", JSON.valueToTree(params));
        line.put("bytes", Utils.toArray(bytes));
        line.set("expected", expected);
        out.write(line.toString());
        out.newLine();
    }
}
