// Package ksy converts Kafka message definitions to Kaitai Struct specs.
package ksy

import (
	"embed"
	"fmt"
	"io/fs"

	"github.com/conduktor/kafka-kaitai/internal/schema"
)

// File is one .ksy file.
type File struct {
	Name    string
	Content []byte
}

// The encodings below the messages: Kafka does not define them in JSON.
//
//go:embed primitives/*.ksy
var primitiveSpecs embed.FS

// Generate returns the specs of all the messages, those of their primitive
// types, and those that find the version of a message by themselves: kafka_request
// and kafka_response for a frame, consumer_subscription and consumer_assignment
// for the metadata of a consumer. The source names the Kafka release in the header of each file.
func Generate(messages []schema.Message, source string) ([]File, error) {
	var files []File
	for _, m := range messages {
		if m.ValidVersions.Empty() {
			continue
		}
		f, err := convertMessage(m, source)
		if err != nil {
			return nil, fmt.Errorf("%s: %w", m.Name, err)
		}
		files = append(files, f)
	}
	requests, err := convertRequests(messages, source)
	if err != nil {
		return nil, err
	}
	responses, err := convertResponses(messages, source)
	if err != nil {
		return nil, err
	}
	files = append(files, requests, responses)
	for _, m := range messages {
		if id, ok := consumerMetadata[m.Name]; ok {
			f, err := convertConsumerMetadata(m, id, source)
			if err != nil {
				return nil, err
			}
			files = append(files, f)
		}
	}

	primitives, err := fs.Glob(primitiveSpecs, "primitives/*.ksy")
	if err != nil {
		return nil, err
	}
	for _, p := range primitives {
		content, err := primitiveSpecs.ReadFile(p)
		if err != nil {
			return nil, err
		}
		files = append(files, File{Name: p[len("primitives/"):], Content: content})
	}
	seen := map[string]bool{}
	for _, f := range files {
		if seen[f.Name] {
			return nil, fmt.Errorf("%s would be written twice", f.Name)
		}
		seen[f.Name] = true
	}
	return files, nil
}
