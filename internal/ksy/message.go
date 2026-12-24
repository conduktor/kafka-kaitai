package ksy

import (
	"fmt"
	"maps"
	"regexp"
	"slices"
	"strings"

	"github.com/conduktor/kafka-kaitai/internal/schema"
)

// primitives maps the fixed-size Kafka types. A bool is a full byte: false when
// zero, true for any other value.
var primitives = map[string]string{
	"bool": "u1", "int8": "s1", "int16": "s2", "int32": "s4", "int64": "s8",
	"uint16": "u2", "uint32": "u4", "float64": "f8",
}

// variableLength maps the types that flexible versions encode differently to
// their hand-written spec.
var variableLength = map[string]string{
	"string": "kafka_string", "bytes": "kafka_bytes", "records": "kafka_records",
}

// messageBuilder converts one Kafka message to one spec that takes the version
// as a parameter.
type messageBuilder struct {
	valid    schema.Versions
	flexible schema.Versions
	common   map[string]bool
	names    map[string]string // struct name to type ID

	types   ordered[typeSpec]
	imports map[string]bool
}

func convertMessage(m schema.Message, source string) (File, error) {
	b := &messageBuilder{
		valid:    *m.ValidVersions,
		flexible: schema.OrNone(m.FlexibleVersions),
		common:   map[string]bool{},
		imports:  map[string]bool{},
	}
	for _, s := range m.CommonStructs {
		b.common[s.Name] = true
	}
	b.names = typeNames(m)
	seq, err := b.structSeq(m.Name, m.Fields, b.valid)
	if err != nil {
		return File{}, err
	}
	for _, s := range m.CommonStructs {
		if err := b.addStruct(s.Name, s.Fields, b.valid.Intersect(s.Versions)); err != nil {
			return File{}, err
		}
	}
	passVersion(seq, b.types)
	out := spec{
		Meta:   newMeta(snake(m.Name), "Kafka "+m.Name, slices.Sorted(maps.Keys(b.imports))),
		Doc:    messageDoc(m),
		Params: []attr{versionParam},
		Seq:    seq,
		Types:  b.types,
	}
	if err := checkIDs(out); err != nil {
		return File{}, err
	}
	return out.file(source + ", " + m.Name + ".json")
}

func (b *messageBuilder) addStruct(name string, fields []schema.Field, in schema.Versions) error {
	// Reserve the position first: a type then comes before the types it uses.
	at := len(b.types)
	b.types = append(b.types, entry[typeSpec]{key: b.names[name]})
	seq, err := b.structSeq(name, fields, in)
	b.types[at].value.Seq = seq
	return err
}

// structSeq converts the fields of a struct that exists in the versions in.
func (b *messageBuilder) structSeq(name string, fields []schema.Field, in schema.Versions) ([]attr, error) {
	seq := []attr{}
	var tagged []schema.Field
	for _, f := range fields {
		versions, tags := schema.OrNone(f.Versions), schema.OrNone(f.TaggedVersions)
		if f.Versions == nil {
			versions = tags
		}
		untagged := versions
		if !tags.Empty() {
			// Kafka requires this too: tagged versions are the last versions of the field.
			if !versions.Contains(tags) || tags.High != versions.High || f.Tag == nil {
				return nil, fmt.Errorf("field %s: invalid tagged versions %s", f.Name, tags)
			}
			untagged.High = tags.Low - 1
			if !tags.Intersect(in).Empty() {
				tagged = append(tagged, f)
			}
		}
		if present := in.Intersect(untagged); !present.Empty() {
			attrs, err := b.field(f, present, in)
			if err != nil {
				return nil, err
			}
			seq = append(seq, attrs...)
		}
		// A field with its own struct defines it in place.
		element := strings.TrimPrefix(f.Type, "[]")
		if used := in.Intersect(versions); isStruct(element) && !b.common[element] && !used.Empty() {
			if err := b.addStruct(element, f.Fields, used); err != nil {
				return nil, err
			}
		}
	}
	section, err := b.taggedSection(name, tagged, in)
	return append(seq, section...), err
}

// field converts a field that the versions present read in place, out of the
// versions in of its struct.
func (b *messageBuilder) field(f schema.Field, present, in schema.Versions) ([]attr, error) {
	id := fieldID(f.Name)
	condition := within(present, in)
	nullable := schema.OrNone(f.NullableVersions).Intersect(present)
	out := attr{ID: id, OrigID: f.Name, EntityType: f.EntityType, If: condition, Doc: fieldDoc(f, nullable, present)}
	if f.Default != nil {
		out.Default = fmt.Sprint(f.Default)
	}

	compact := b.compact(f, present)
	element, isArray := strings.CutPrefix(f.Type, "[]")
	switch {
	case primitives[element] != "":
		out.Type = primitives[element]
	case variableLength[element] != "":
		out.Type = b.imported(variableLength[element], compact)
	case element == "uuid":
		out.Size = 16
	case isStruct(element):
		out.Type = b.names[element]
	default:
		return nil, fmt.Errorf("field %s: unknown type %s", f.Name, f.Type)
	}

	switch {
	case isArray:
		length := attr{ID: "num_" + snake(f.Name), Type: b.imported("array_length", compact), If: condition}
		out.Repeat, out.RepeatExpr = "expr", length.ID+".value"
		if !nullable.Empty() {
			out.If = length.ID + ".value >= 0"
			if condition != "" {
				// Not an "and": the Go target would read the length even when it is absent.
				out.If = condition + " ? " + out.If + " : false"
			}
		}
		return []attr{length, out}, nil
	case isStruct(element) && !nullable.Empty():
		if nullable != present {
			return nil, fmt.Errorf("field %s: struct nullable in only some of its versions", f.Name)
		}
		presence := attr{ID: snake(f.Name) + "_presence", Type: "s1", If: condition, Doc: "Negative when " + id + " is null."}
		out.If = and(condition, presence.ID+" >= 0")
		return []attr{presence, out}, nil
	}
	return []attr{out}, nil
}

func (b *messageBuilder) imported(name, param string) string {
	b.imports[name] = true
	return name + "(" + param + ")"
}

// compact returns the expression that tells whether a field uses the compact
// encoding of flexible versions.
func (b *messageBuilder) compact(f schema.Field, present schema.Versions) string {
	flexible := b.flexible
	if f.FlexibleVersions != nil {
		flexible = *f.FlexibleVersions
	}
	switch flexible.Intersect(present) {
	case schema.None:
		return "false"
	case present:
		return "true"
	}
	return within(flexible, present)
}

// taggedSection converts the tagged fields that end every struct of a flexible
// version. Kafka never reuses a tag, so a known tag has one meaning whatever the
// version.
func (b *messageBuilder) taggedSection(name string, fields []schema.Field, in schema.Versions) ([]attr, error) {
	flexible := b.flexible.Intersect(in)
	if flexible.Empty() {
		if len(fields) > 0 {
			return nil, fmt.Errorf("struct %s has tagged fields, but no flexible version", name)
		}
		return nil, nil
	}
	b.imports["unsigned_varint"] = true
	condition := within(flexible, in)
	num := attr{ID: "num_tagged_fields", Type: "unsigned_varint", If: condition}
	section := attr{ID: "tagged_fields", Type: "tagged_field", Repeat: "expr", RepeatExpr: num.ID + ".value", If: condition}
	if len(fields) == 0 {
		b.imports["tagged_field"] = true
		return []attr{num, section}, nil
	}

	// Not named data like in tagged_field: the Rust backend of the Kaitai
	// compiler finds a member by its name alone, and takes one for the other.
	section.Type = snake(name) + "_tagged_field"
	known := switchType{SwitchOn: "tag.value.as<s4>"}
	var types ordered[typeSpec]
	for _, f := range fields {
		present := f.TaggedVersions.Intersect(in)
		if isStruct(f.Type) && !schema.OrNone(f.NullableVersions).Intersect(present).Empty() {
			return nil, fmt.Errorf("field %s: tagged nullable structs are not supported", f.Name)
		}
		seq, err := b.field(f, present, present)
		if err != nil {
			return nil, err
		}
		id := snake(name) + "_" + snake(f.Name) + "_tag"
		known.Cases = append(known.Cases, entry[string]{int(*f.Tag), id})
		types = append(types, entry[typeSpec]{id, typeSpec{Seq: seq}})
	}
	b.types = append(b.types, entry[typeSpec]{section.Type, typeSpec{Seq: []attr{
		{ID: "tag", Type: "unsigned_varint"},
		{ID: "len_data", Type: "unsigned_varint"},
		{ID: "content", Size: "len_data.value", Type: known},
	}}})
	b.types = append(b.types, types...)
	return []attr{num, section}, nil
}

func messageDoc(m schema.Message) string {
	doc := "Valid versions: " + m.ValidVersions.String() + "."
	if d := schema.OrNone(m.DeprecatedVersions); !d.Empty() {
		doc += "\nDeprecated versions: " + d.String() + "."
	}
	doc += "\nFlexible versions: " + schema.OrNone(m.FlexibleVersions).String() + "."
	if m.LatestVersionUnstable {
		doc += "\nThe latest version is unstable."
	}
	if m.Notes != "" {
		doc += "\n\n" + m.Notes
	}
	return doc
}

func fieldDoc(f schema.Field, nullable, present schema.Versions) string {
	parts := []string{strings.TrimSpace(f.About)}
	switch strings.TrimPrefix(f.Type, "[]") {
	case "bool":
		parts = append(parts, "Boolean.")
	case "uuid":
		parts = append(parts, "UUID.")
	}
	if nullable == present {
		parts = append(parts, "Nullable.")
	} else if !nullable.Empty() {
		parts = append(parts, "Nullable in versions "+nullable.String()+".")
	}
	return strings.TrimSpace(strings.Join(parts, " "))
}

// within returns the condition for a version of the range in to belong to v,
// empty when it always does.
func within(v, in schema.Versions) string {
	low, high := "", ""
	if v.Low > in.Low {
		low = fmt.Sprintf("api_version >= %d", v.Low)
	}
	if v.High < in.High {
		high = fmt.Sprintf("api_version <= %d", v.High)
	}
	return and(low, high)
}

func and(a, b string) string {
	if a == "" || b == "" {
		return a + b
	}
	return a + " and " + b
}

var (
	versionParam = attr{ID: "api_version", Type: "s2"}
	usesVersion  = regexp.MustCompile(`\bapi_version\b`)
)

// passVersion gives an api_version parameter to the types that depend on the
// version, directly or through another type. They cannot take it from _root,
// which the Go target leaves nil in imported specs.
func passVersion(root []attr, types ordered[typeSpec]) {
	dependent := map[string]bool{}
	depends := func(a attr) bool {
		switch t := a.Type.(type) {
		case string:
			return usesVersion.MatchString(t) || usesVersion.MatchString(a.If) || dependent[t]
		case switchType:
			return slices.ContainsFunc(t.Cases, func(c entry[string]) bool { return dependent[c.value] })
		}
		return usesVersion.MatchString(a.If)
	}
	for again := true; again; {
		again = false
		for _, t := range types {
			if id := t.key.(string); !dependent[id] && slices.ContainsFunc(t.value.Seq, depends) {
				dependent[id], again = true, true
			}
		}
	}

	withVersion := func(typeID string) string {
		if dependent[typeID] {
			return typeID + "(api_version)"
		}
		return typeID
	}
	pass := func(seq []attr) {
		for i, a := range seq {
			switch t := a.Type.(type) {
			case string:
				seq[i].Type = withVersion(t)
			case switchType:
				for j, c := range t.Cases {
					t.Cases[j].value = withVersion(c.value)
				}
			}
		}
	}
	pass(root)
	for i, t := range types {
		if dependent[t.key.(string)] {
			types[i].value.Params = []attr{versionParam}
		}
		pass(t.value.Seq)
	}
}
