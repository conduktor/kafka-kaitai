package ksy

import (
	"strings"
	"testing"

	"github.com/conduktor/kafka-kaitai/internal/schema"
)

func convert(t *testing.T, fields string) (string, error) {
	t.Helper()
	m, err := schema.Parse([]byte(`{ "name": "Demo", "type": "data", "validVersions": "0-3", "flexibleVersions": "2+", "fields": [` + fields + `] }`))
	if err != nil {
		t.Fatal(err)
	}
	f, err := convertMessage(m, "test")
	return string(f.Content), err
}

// What no released message does. The conformance test covers the rest.
func TestConvertMessageRefuses(t *testing.T) {
	for name, fields := range map[string]string{
		"defined twice": `
			{ "name": "NumThings", "type": "int32", "versions": "0+" },
			{ "name": "Things", "type": "[]int32", "versions": "0+" }`,
		"unknown type": `{ "name": "A", "type": "decimal", "versions": "0+" }`,
		"nullable in only some": `
			{ "name": "A", "type": "S", "versions": "0+", "nullableVersions": "1+", "fields": [
				{ "name": "B", "type": "int8", "versions": "0+" } ] }`,
		"tagged nullable": `
			{ "name": "A", "type": "S", "versions": "2+", "nullableVersions": "2+", "taggedVersions": "2+", "tag": 0, "fields": [
				{ "name": "B", "type": "int8", "versions": "2+" } ] }`,
	} {
		if _, err := convert(t, fields); err == nil || !strings.Contains(err.Error(), name) {
			t.Errorf("%s: got %v", name, err)
		}
	}
}

// Kafka allows a field to become tagged in a later version.
func TestFieldThatBecomesTagged(t *testing.T) {
	spec, err := convert(t, `{ "name": "A", "type": "int8", "versions": "1+", "taggedVersions": "3+", "tag": 5 }`)
	if err != nil {
		t.Fatal(err)
	}
	for _, want := range []string{"if: api_version >= 1 and api_version <= 2", "5: demo_a_tag"} {
		if !strings.Contains(spec, want) {
			t.Errorf("%q is missing from:\n%s", want, spec)
		}
	}
}
