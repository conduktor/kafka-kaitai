package ksy

import (
	"fmt"
	"slices"
	"strconv"
	"strings"

	"github.com/conduktor/kafka-kaitai/internal/schema"
)

const (
	apiVersionsKey        = 18
	controlledShutdownKey = 7

	// Values for an API key without message. Neither fits in a byte, otherwise
	// the lookup tables would be compiled to byte arrays.
	never       = 32767 // above every version
	unsupported = -1    // below every version

	unsupportedVersionError = 35
)

// api is one API key with the request or the response sent for it.
type api struct {
	key     int
	message schema.Message
}

func apisOf(messages []schema.Message, messageType string) ([]api, error) {
	var apis []api
	for _, m := range messages {
		if m.Type != messageType {
			continue
		}
		if m.APIKey == nil {
			return nil, fmt.Errorf("%s has no apiKey", m.Name)
		}
		apis = append(apis, api{*m.APIKey, m})
	}
	slices.SortFunc(apis, func(a, b api) int { return a.key - b.key })
	for i, a := range apis {
		if i > 0 && apis[i-1].key == a.key {
			return nil, fmt.Errorf("%s and %s share API key %d", apis[i-1].message.Name, a.message.Name, a.key)
		}
	}
	return apis, nil
}

// table is a lookup by API key. Keys with no message get the value missing.
func table(apis []api, missing int, value func(schema.Message) int) string {
	cells := slices.Repeat([]string{strconv.Itoa(missing)}, apis[len(apis)-1].key+1)
	for _, a := range apis {
		if !a.message.ValidVersions.Empty() {
			cells[a.key] = strconv.Itoa(value(a.message))
		}
	}
	return "[" + strings.Join(cells, ", ") + "]"
}

func firstFlexible(m schema.Message) int {
	if f := schema.OrNone(m.FlexibleVersions); !f.Empty() {
		return f.Low
	}
	return never
}

// lookups are the instances shared by requests and responses. They read the
// properties of an API key that is only known at run time. Each table has its own
// instance, because Lua cannot index a literal.
func lookups(apis []api) ordered[instance] {
	at := func(table string) instance { return instance{Value: table + "[api_key]", If: "is_known"} }
	return ordered[instance]{
		{"first_versions", instance{Value: table(apis, never, func(m schema.Message) int { return m.ValidVersions.Low })}},
		{"last_versions", instance{Value: table(apis, unsupported, func(m schema.Message) int { return m.ValidVersions.High })}},
		{"first_flexible_versions", instance{Value: table(apis, never, firstFlexible)}},
		{"is_known", instance{Value: fmt.Sprintf("api_key >= 0 and api_key <= %d", apis[len(apis)-1].key)}},
		{"first_version", at("first_versions")},
		{"last_version", at("last_versions")},
		{"first_flexible_version", at("first_flexible_versions")},
	}
}

func bodyCases(apis []api, version string) (cases ordered[string], imports []string) {
	for _, a := range apis {
		if a.message.ValidVersions.Empty() {
			continue
		}
		id := snake(a.message.Name)
		imports = append(imports, id)
		cases = append(cases, entry[string]{a.key, id + "(" + version + ")"})
	}
	return cases, imports
}

func supported(version string) string {
	return fmt.Sprintf("is_known and %[1]s.as<s4> >= first_version.as<s4> and %[1]s.as<s4> <= last_version.as<s4>", version)
}

func convertRequests(messages []schema.Message, source string) (File, error) {
	apis, err := apisOf(messages, "request")
	if err != nil {
		return File{}, err
	}
	cases, imports := bodyCases(apis, "api_version")

	// A key that this Kafka release does not know belongs to a newer API, which
	// can only have flexible versions.
	headerVersion := "not is_known or api_version.as<s4> >= first_flexible_version.as<s4> ? 2 : 1"
	for _, a := range apis {
		if a.key == controlledShutdownKey && a.message.ValidVersions.Low == 0 && !a.message.ValidVersions.Empty() {
			headerVersion = fmt.Sprintf("api_key == %d and api_version == 0 ? 0 : (%s)", a.key, headerVersion)
		}
	}
	zero, two := 0, 2
	instances := ordered[instance]{
		{"api_key", instance{Pos: &zero, Type: "s2"}},
		{"api_version", instance{Pos: &two, Type: "s2"}},
	}
	instances = append(instances, lookups(apis)...)
	instances = append(instances,
		entry[instance]{"header_version", instance{Value: headerVersion}},
		entry[instance]{"is_supported", instance{Value: supported("api_version")}},
	)
	s := envelope("request", "Kafka request", "header_version.as<s2>", "request_header", nil, cases, imports, instances)
	s.Doc = "A Kafka request as sent on the wire: its size, its header, then its body.\n" +
		"The body stays raw bytes when this Kafka release does not support the API key or its version."
	return s.file(source)
}

func convertResponses(messages []schema.Message, source string) (File, error) {
	apis, err := apisOf(messages, "response")
	if err != nil {
		return File{}, err
	}
	cases, imports := bodyCases(apis, "body_version.as<s2>")
	four := 4
	instances := append(lookups(apis),
		entry[instance]{"header_version", instance{
			Value: fmt.Sprintf("api_key != %d and (not is_known or api_version.as<s4> >= first_flexible_version.as<s4>) ? 1 : 0", apiVersionsKey),
			Doc:   "An ApiVersions response always has a v0 header, because the client does not know yet what the broker supports (KIP-511).",
		}},
		entry[instance]{"api_versions_error", instance{Pos: &four, Type: "s2", If: fmt.Sprintf("api_key == %d", apiVersionsKey)}},
		entry[instance]{"body_version", instance{
			Value: fmt.Sprintf("api_key == %d and api_versions_error == %d ? (0).as<s4> : api_version.as<s4>", apiVersionsKey, unsupportedVersionError),
			Doc:   "A broker that does not support the version of an ApiVersions request answers in v0 with UNSUPPORTED_VERSION (KIP-511).",
		}},
		entry[instance]{"is_supported", instance{Value: supported("body_version")}},
	)
	params := []attr{{ID: "api_key", Type: "s2"}, versionParam}
	s := envelope("response", "Kafka response", "header_version.as<s2>", "response_header", params, cases, imports, instances)
	s.Doc = "A Kafka response as sent on the wire: its size, its header, then its body.\n" +
		"A response does not carry its API key or its version. Take them from the request with the same correlation ID.\n" +
		"The body stays raw bytes when this Kafka release does not support the API key or its version."
	return s.file(source)
}

func envelope(content, title, headerVersion, header string, params []attr, cases ordered[string], imports []string, instances ordered[instance]) spec {
	arguments := ""
	if len(params) > 0 {
		arguments = "(api_key, api_version)"
	}
	return spec{
		Meta:   newMeta("kafka_"+content, title, append([]string{header}, imports...)),
		Params: params,
		Seq: []attr{
			{ID: "len_message", Type: "s4"},
			{ID: "message", Type: content + arguments, Size: "len_message"},
		},
		Types: ordered[typeSpec]{{content, typeSpec{
			Params: params,
			Seq: []attr{
				{ID: "header", Type: header + "(" + headerVersion + ")"},
				{ID: "body", SizeEOS: true, Type: switchType{SwitchOn: "is_supported ? api_key.as<s4> : (-1).as<s4>", Cases: cases}},
			},
			Instances: instances,
		}}},
	}
}
