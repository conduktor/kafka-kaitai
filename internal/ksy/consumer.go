package ksy

import (
	"fmt"

	"github.com/conduktor/kafka-kaitai/internal/schema"
)

// consumerMetadata maps the messages that a consumer puts in the bytes fields
// of JoinGroup and SyncGroup to the ID of the spec that reads such a field.
var consumerMetadata = map[string]string{
	"ConsumerProtocolSubscription": "consumer_subscription",
	"ConsumerProtocolAssignment":   "consumer_assignment",
}

// convertConsumerMetadata reads the version in front of the message, like the
// class ConsumerProtocol in Kafka: a version newer than the last known one is
// read as that one, because each version only adds fields at the end.
func convertConsumerMetadata(m schema.Message, id, source string) (File, error) {
	message := snake(m.Name)
	last := m.ValidVersions.High
	s := spec{
		Meta: newMeta(id, "Kafka "+m.Name+" with its version", []string{message}),
		Doc: "Only for a group whose protocol type is \"consumer\": Kafka Connect and others put their own format in the same fields.\n" +
			"A newer version may leave unread bytes at the end.",
		Seq: []attr{
			{ID: "version", Type: "s2"},
			{ID: "content", Type: message + "(known_version.as<s2>)"},
		},
		Instances: ordered[instance]{{"known_version", instance{
			Value: fmt.Sprintf("version > %[1]d ? (%[1]d).as<s4> : version.as<s4>", last),
		}}},
	}
	return s.file(source + ", " + m.Name + ".json")
}
