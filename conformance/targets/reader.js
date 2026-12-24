const fs = require("fs");
const { KaitaiStream } = require("kaitai-struct");
const [parsers, input] = process.argv.slice(2);
const { KafkaRequest } = require(`${parsers}/KafkaRequest.js`);
const { KafkaResponse } = require(`${parsers}/KafkaResponse.js`);
const { RecordBatches } = require(`${parsers}/RecordBatches.js`);

function envelope({ header, body }) {
  const raw = body instanceof Uint8Array;
  if (!raw && !body._io.isEof()) throw new Error("unread bytes");
  return `${header.correlationId} ${raw ? "raw" : "parsed"}`;
}

function entry(e) {
  if (!e.isComplete) return [`truncated ${e.truncated.length}`];
  const batch = e.body.content;
  if (batch instanceof RecordBatches.LegacyMessage) return [`legacy ${batch.crc} ${batch.compression}`];
  const head = `batch ${e.baseOffset} ${batch.crc} ${batch.compression}`;
  const records = batch.compression === 0 ? batch.records : [];
  return [head, ...records.map((r) => `${r.offsetDelta.value} ${r.timestampDelta.value} ${r.value.lenValue.value}`)];
}

for (const line of fs.readFileSync(input, "utf8").trimEnd().split("\n")) {
  const [kind, key, version, hex] = line.split(" ");
  const io = new KaitaiStream(new Uint8Array(Buffer.from(hex === "-" ? "" : hex, "hex")));
  if (kind === "Q") console.log(envelope(new KafkaRequest(io).message));
  else if (kind === "P") console.log(envelope(new KafkaResponse(io, null, null, Number(key), Number(version)).message));
  else console.log(new RecordBatches(io).entries.flatMap(entry).join(","));
}
