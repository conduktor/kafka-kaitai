parsers, input = ARGV
$LOAD_PATH.unshift(parsers)
%w[consumer_subscription kafka_request kafka_response record_batches].each { |f| require f }

def envelope(message)
  raw = message.body.is_a?(String)
  raise 'unread bytes' unless raw || message.body._io.eof?
  "#{message.header.correlation_id} #{raw ? 'raw' : 'parsed'}"
end

def entry(e)
  return ["truncated #{e.truncated.bytesize}"] unless e.is_complete
  batch = e.body.content
  compression = RecordBatches::COMPRESSION_TYPE.key(batch.compression) || batch.compression
  return ["legacy #{batch.crc} #{compression}"] if batch.is_a?(RecordBatches::LegacyMessage)
  records = compression.zero? ? batch.records : []
  ["batch #{e.base_offset} #{batch.crc} #{compression}"] +
    records.map { |r| "#{r.offset_delta.value} #{r.timestamp_delta.value} #{r.value.len_value.value}" }
end

File.foreach(input) do |line|
  kind, key, version, hex = line.split
  io = Kaitai::Struct::Stream.new([hex.delete("-")].pack("H*"))
  puts case kind
       when "Q" then envelope(KafkaRequest.new(io).message)
       when "P" then envelope(KafkaResponse.new(io, nil, nil, key.to_i, version.to_i).message)
       when "S" then ConsumerSubscription.new(io).then { |s| "#{s.version} #{s.content.topics.size}" }
       else RecordBatches.new(io).entries.flat_map { |e| entry(e) }.join(",")
       end
end
