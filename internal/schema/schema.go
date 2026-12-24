// Package schema reads the JSON message definitions that Apache Kafka compiles
// into its own Java protocol classes.
package schema

import (
	"archive/zip"
	"bytes"
	"encoding/json"
	"errors"
	"fmt"
	"io"
	"path"
	"strconv"
	"strings"
)

type Message struct {
	Name                  string
	Type                  string // request, response, header or data
	APIKey                *int
	ValidVersions         *Versions
	DeprecatedVersions    *Versions
	FlexibleVersions      *Versions
	Fields                []Field
	CommonStructs         []Struct
	Listeners             []string
	LatestVersionUnstable bool

	// Notes holds the comments Kafka keeps above validVersions: the changelog
	// of the message, version by version.
	Notes string `json:"-"`
}

type Struct struct {
	Name     string
	Versions Versions
	Fields   []Field
}

type Field struct {
	Name             string
	Type             string
	Versions         *Versions
	NullableVersions *Versions
	TaggedVersions   *Versions
	FlexibleVersions *Versions // overrides the message, for string and bytes only
	Tag              *Tag
	Default          any
	EntityType       string
	About            string
	Fields           []Field
	Ignorable        bool
	MapKey           bool
	ZeroCopy         bool
}

// Tag is the number of a tagged field, which some definitions write as a string.
type Tag int

func (t *Tag) UnmarshalJSON(b []byte) error {
	n, err := strconv.Atoi(strings.Trim(string(b), `"`))
	*t = Tag(n)
	return err
}

// OrNone reads an optional version range.
func OrNone(v *Versions) Versions {
	if v == nil {
		return None
	}
	return *v
}

const messageDir = "common/message"

// ReadJar reads every message definition packaged in a kafka-clients jar.
func ReadJar(r io.ReaderAt, size int64) ([]Message, error) {
	jar, err := zip.NewReader(r, size)
	if err != nil {
		return nil, err
	}
	var messages []Message
	for _, f := range jar.File {
		if path.Dir(f.Name) != messageDir || path.Ext(f.Name) != ".json" {
			continue
		}
		src, err := readEntry(f)
		if err != nil {
			return nil, err
		}
		m, err := Parse(src)
		if err != nil {
			return nil, fmt.Errorf("%s: %w", f.Name, err)
		}
		messages = append(messages, m)
	}
	if len(messages) == 0 {
		return nil, errors.New("no message definition in this jar: is it kafka-clients?")
	}
	return messages, nil
}

func readEntry(f *zip.File) ([]byte, error) {
	rc, err := f.Open()
	if err != nil {
		return nil, err
	}
	defer rc.Close()
	return io.ReadAll(rc)
}

// Parse decodes one definition. It rejects unknown attributes, because one that
// Kafka adds later could change the wire format.
func Parse(src []byte) (Message, error) {
	body, notes := splitComments(string(src))
	dec := json.NewDecoder(bytes.NewReader([]byte(body)))
	dec.DisallowUnknownFields()
	m := Message{Notes: notes}
	if err := dec.Decode(&m); err != nil {
		return m, err
	}
	if m.Name == "" || m.ValidVersions == nil {
		return m, errors.New("missing name or validVersions")
	}
	if !m.ValidVersions.Empty() && m.FlexibleVersions == nil {
		return m, errors.New("missing flexibleVersions")
	}
	return m, nil
}

// splitComments removes the // comments, which JSON does not allow, and returns
// those found between the opening brace and validVersions.
func splitComments(src string) (body, notes string) {
	var out, note strings.Builder
	opened, versioned := false, false
	for line := range strings.Lines(src) {
		code, comment, found := cutComment(line)
		opened = opened || strings.Contains(code, "{")
		versioned = versioned || strings.Contains(code, `"validVersions"`)
		if found && opened && !versioned {
			note.WriteString(strings.TrimSpace(comment) + "\n")
		}
		out.WriteString(code + "\n")
	}
	return out.String(), strings.TrimSpace(note.String())
}

func cutComment(line string) (code, comment string, found bool) {
	inString := false
	for i := 0; i < len(line); i++ {
		switch {
		case inString && line[i] == '\\':
			i++
		case line[i] == '"':
			inString = !inString
		case !inString && strings.HasPrefix(line[i:], "//"):
			return line[:i], line[i+2:], true
		}
	}
	return strings.TrimRight(line, "\n"), "", false
}
