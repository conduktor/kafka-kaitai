import io.conduktor.kaitai.kafka.*;
import io.kaitai.struct.ByteBufferKaitaiStream;
import io.kaitai.struct.KaitaiStruct;
import java.nio.file.Files;
import java.nio.file.Path;
import java.util.ArrayList;
import java.util.HexFormat;
import java.util.List;

public class Reader {

    public static void main(String[] args) throws Exception {
        for (String line : Files.readAllLines(Path.of(args[0]))) {
            String[] parts = line.split(" ");
            short key = Short.parseShort(parts[1]);
            short version = Short.parseShort(parts[2]);
            var io = new ByteBufferKaitaiStream(HexFormat.of().parseHex(parts[3].replace("-", "")));
            System.out.println(switch (parts[0]) {
                case "Q" -> {
                    var message = new KafkaRequest(io).message();
                    yield envelope(message.header().correlationId(), message.body());
                }
                case "P" -> {
                    var message = new KafkaResponse(io, key, version).message();
                    yield envelope(message.header().correlationId(), message.body());
                }
                case "S" -> {
                    var subscription = new ConsumerSubscription(io);
                    yield subscription.version() + " " + subscription.content().topics().size();
                }
                default -> records(new RecordBatches(io));
            });
        }
    }

    private static String envelope(int correlationId, Object body) {
        if (body instanceof KaitaiStruct parsed && !parsed._io().isEof()) {
            throw new IllegalStateException("unread bytes");
        }
        return correlationId + (body instanceof KaitaiStruct ? " parsed" : " raw");
    }

    private static String records(RecordBatches batches) {
        List<String> out = new ArrayList<>();
        for (var entry : batches.entries()) {
            if (!entry.isComplete()) {
                out.add("truncated " + entry.truncated().length);
            } else if (entry.body().content() instanceof RecordBatches.LegacyMessage legacy) {
                out.add("legacy " + legacy.crc() + " " + legacy.compression().id());
            } else {
                var batch = (RecordBatches.RecordBatch) entry.body().content();
                out.add("batch " + entry.baseOffset() + " " + batch.crc() + " " + batch.compression().id());
                if (batch.compression() == RecordBatches.CompressionType.NONE) {
                    for (var r : batch.records()) {
                        out.add(r.offsetDelta().value() + " " + r.timestampDelta().value() + " " + r.value().lenValue().value());
                    }
                }
            }
        }
        return String.join(",", out);
    }
}
