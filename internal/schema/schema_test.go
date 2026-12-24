package schema

import (
	"strings"
	"testing"
)

func TestParseKeepsNotesAndIgnoresComments(t *testing.T) {
	m, err := Parse([]byte(`// License header.
{
  "apiKey": 1, "type": "request", "name": "DemoRequest",
  // Version 1 adds Url.
  "validVersions": "0-1", // trailing
  "flexibleVersions": "none",
  "fields": [
    // Not a note.
    { "name": "Url", "type": "string", "versions": "1+", "about": "Like https://kafka.apache.org \"//\"." }
  ]
}`))
	if err != nil {
		t.Fatal(err)
	}
	if m.Notes != "Version 1 adds Url." {
		t.Errorf("notes = %q", m.Notes)
	}
	if about := m.Fields[0].About; about != `Like https://kafka.apache.org "//".` {
		t.Errorf("about = %q", about)
	}
}

func TestParseRejectsWhatItDoesNotKnow(t *testing.T) {
	_, err := Parse([]byte(`{ "name": "X", "type": "data", "validVersions": "0", "flexibleVersions": "0+", "encoding": "new" }`))
	if err == nil || !strings.Contains(err.Error(), "encoding") {
		t.Errorf("an unknown attribute gave %v", err)
	}
}

func TestParseVersions(t *testing.T) {
	for in, want := range map[string]Versions{
		"3+": {3, unbounded}, "0-2": {0, 2}, "7": {7, 7}, "none": None, "": None,
	} {
		if got, err := ParseVersions(in); err != nil || got != want {
			t.Errorf("%q = %v, %v", in, got, err)
		}
	}
	if _, err := ParseVersions("1-x"); err == nil {
		t.Error("1-x was accepted")
	}
}
