package ksy

import (
	"fmt"
	"regexp"
	"slices"
	"strings"
	"unicode"

	"github.com/conduktor/kafka-kaitai/internal/schema"
)

func isStruct(typeName string) bool { return unicode.IsUpper(rune(typeName[0])) }

// snake follows Kafka's own MessageGenerator.toSnakeCase, so that KRaftVersion
// gives kraft_version.
func snake(name string) string {
	var out strings.Builder
	afterUpper := true
	for _, r := range name {
		upper := unicode.IsUpper(r)
		if upper && !afterUpper {
			out.WriteByte('_')
		}
		out.WriteRune(unicode.ToLower(r))
		afterUpper = upper
	}
	return out.String()
}

// keywords are the words that the targets keeping snake case (Rust, Python, Ruby,
// Lua) reserve, and that the Kaitai compiler does not always escape.
var keywords = strings.Fields(`
	abstract alias and as assert async await become begin box break case class
	const continue crate def del do dyn elif else elsif end ensure enum except
	extern false final finally fn for from function global goto if impl import in
	is lambda let local loop macro match mod module move mut next nil nonlocal not
	or override pass priv pub raise redo ref repeat rescue retry return self static
	struct super then trait true try type typeof undef unless unsafe unsized until
	use virtual when where while with yield`)

// fieldID adds an underscore to a keyword. Targets in camel case drop it.
func fieldID(name string) string {
	id := snake(name)
	if slices.Contains(keywords, id) {
		return id + "_"
	}
	return id
}

// typeNames gives an ID to every struct of a message. C# refuses a type named
// like a member of the class around it, or like one of its own members: such a
// struct gets a suffix.
func typeNames(m schema.Message) map[string]string {
	names := map[string]string{}
	members := map[string]bool{"api_version": true}
	for _, f := range m.Fields {
		members[snake(f.Name)] = true
	}
	var visit func(name string, fields []schema.Field)
	visit = func(name string, fields []schema.Field) {
		id := snake(name)
		taken := members[id]
		for _, f := range fields {
			taken = taken || snake(f.Name) == id
		}
		if taken {
			id += "_struct"
		}
		names[name] = id
		for _, f := range fields {
			if len(f.Fields) > 0 {
				visit(strings.TrimPrefix(f.Type, "[]"), f.Fields)
			}
		}
	}
	for _, s := range m.CommonStructs {
		visit(s.Name, s.Fields)
	}
	for _, f := range m.Fields {
		if len(f.Fields) > 0 {
			visit(strings.TrimPrefix(f.Type, "[]"), f.Fields)
		}
	}
	return names
}

var validID = regexp.MustCompile(`^[a-z][a-z0-9_]*$`)

// checkIDs refuses a spec in which two generated names collide.
func checkIDs(s spec) error {
	types := map[string]bool{s.Meta.ID: true}
	for _, a := range slices.Concat(s.Params, s.Seq) {
		types[a.ID] = true
	}
	for _, imported := range s.Meta.Imports {
		types[imported] = true
	}
	if err := checkSeq(s.Meta.ID, slices.Concat(s.Params, s.Seq)); err != nil {
		return err
	}
	for _, t := range s.Types {
		id := t.key.(string)
		if types[id] {
			return fmt.Errorf("type %s has the name of another type or of a field", id)
		}
		types[id] = true
		if err := checkSeq(id, slices.Concat(t.value.Params, t.value.Seq)); err != nil {
			return err
		}
	}
	return nil
}

func checkSeq(owner string, attrs []attr) error {
	seen := map[string]bool{}
	for _, a := range attrs {
		if !validID.MatchString(a.ID) || seen[a.ID] {
			return fmt.Errorf("field %s of %s is invalid or defined twice", a.ID, owner)
		}
		seen[a.ID] = true
	}
	if seen[owner] {
		return fmt.Errorf("type %s has a field of the same name", owner)
	}
	return nil
}
