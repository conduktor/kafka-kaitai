package main

import (
	"bufio"
	"bytes"
	"encoding/hex"
	"fmt"
	"os"
	"strconv"
	"strings"

	"reader/kafka"

	"github.com/kaitai-io/kaitai_struct_go_runtime/kaitai"
)

func must[T any](v T, err error) T {
	if err != nil {
		panic(err)
	}
	return v
}

func check(err error) { must(0, err) }

func envelope(correlationID int32, body any) string {
	parsed, ok := body.(kaitai.Struct)
	if !ok {
		return fmt.Sprintf("%d raw", correlationID)
	}
	if !must(parsed.IO_().EOF()) {
		panic("unread bytes")
	}
	return fmt.Sprintf("%d parsed", correlationID)
}

func records(batches *kafka.RecordBatches) string {
	var out []string
	add := func(format string, args ...any) { out = append(out, fmt.Sprintf(format, args...)) }
	for _, e := range batches.Entries {
		if !must(e.IsComplete()) {
			add("truncated %d", len(e.Truncated))
			continue
		}
		switch batch := e.Body.Content.(type) {
		case *kafka.RecordBatches_LegacyMessage:
			add("legacy %d %d", batch.Crc, must(batch.Compression()))
		case *kafka.RecordBatches_RecordBatch:
			add("batch %d %d %d", e.BaseOffset, batch.Crc, must(batch.Compression()))
			for _, r := range batch.Records {
				add("%d %d %d", must(r.OffsetDelta.Value()), must(r.TimestampDelta.Value()), must(r.Value.LenValue.Value()))
			}
		}
	}
	return strings.Join(out, ",")
}

func main() {
	lines := bufio.NewScanner(must(os.Open(os.Args[1])))
	lines.Buffer(nil, 1<<20)
	for lines.Scan() {
		parts := strings.Split(lines.Text(), " ")
		key := int16(must(strconv.ParseInt(parts[1], 10, 16)))
		version := int16(must(strconv.ParseInt(parts[2], 10, 16)))
		io := kaitai.NewStream(bytes.NewReader(must(hex.DecodeString(strings.Trim(parts[3], "-")))))
		switch parts[0] {
		case "Q":
			q := kafka.NewKafkaRequest()
			check(q.Read(io, nil, q))
			fmt.Println(envelope(q.Message.Header.CorrelationId, q.Message.Body))
		case "P":
			p := kafka.NewKafkaResponse(key, version)
			check(p.Read(io, nil, p))
			fmt.Println(envelope(p.Message.Header.CorrelationId, p.Message.Body))
		case "S":
			s := kafka.NewConsumerSubscription()
			check(s.Read(io, nil, s))
			fmt.Println(s.Version, len(s.Content.Topics))
		default:
			r := kafka.NewRecordBatches()
			check(r.Read(io, nil, r))
			fmt.Println(records(r))
		}
	}
	check(lines.Err())
}
