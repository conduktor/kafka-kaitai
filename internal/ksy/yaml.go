package ksy

import (
	"bytes"
	"fmt"

	"go.yaml.in/yaml/v3"
)

type spec struct {
	Meta      meta
	Doc       string `yaml:",omitempty"`
	Params    []attr `yaml:",omitempty"`
	Seq       []attr
	Instances ordered[instance] `yaml:",omitempty"`
	Types     ordered[typeSpec] `yaml:",omitempty"`
}

type meta struct {
	ID        string
	Title     string
	License   string
	KSVersion string   `yaml:"ks-version"`
	Imports   []string `yaml:",omitempty"`
	Endian    string
}

type typeSpec struct {
	Params    []attr `yaml:",omitempty"`
	Seq       []attr
	Instances ordered[instance] `yaml:",omitempty"`
}

type attr struct {
	ID         string
	OrigID     string `yaml:"-orig-id,omitempty"`
	Default    string `yaml:"-default,omitempty"`
	EntityType string `yaml:"-entity-type,omitempty"`
	Type       any    `yaml:",omitempty"`
	Size       any    `yaml:",omitempty"`
	SizeEOS    bool   `yaml:"size-eos,omitempty"`
	Repeat     string `yaml:",omitempty"`
	RepeatExpr string `yaml:"repeat-expr,omitempty"`
	If         string `yaml:",omitempty"`
	Doc        string `yaml:",omitempty"`
}

type instance struct {
	Pos   *int   `yaml:",omitempty"`
	Type  string `yaml:",omitempty"`
	Value string `yaml:",omitempty"`
	If    string `yaml:",omitempty"`
	Doc   string `yaml:",omitempty"`
}

type switchType struct {
	SwitchOn string `yaml:"switch-on"`
	Cases    ordered[string]
}

// ordered is a YAML mapping that keeps its insertion order.
type ordered[T any] []entry[T]

type entry[T any] struct {
	key   any
	value T
}

func (o ordered[T]) MarshalYAML() (any, error) {
	n := &yaml.Node{Kind: yaml.MappingNode}
	for _, e := range o {
		var k, v yaml.Node
		if err := k.Encode(e.key); err != nil {
			return nil, err
		}
		if err := v.Encode(e.value); err != nil {
			return nil, err
		}
		n.Content = append(n.Content, &k, &v)
	}
	return n, nil
}

func newMeta(id, title string, imports []string) meta {
	return meta{ID: id, Title: title, License: "Apache-2.0", KSVersion: "0.11", Imports: imports, Endian: "be"}
}

func (s spec) file(source string) (File, error) {
	var buf bytes.Buffer
	fmt.Fprintf(&buf, "# Generated from %s. DO NOT EDIT.\n", source)
	enc := yaml.NewEncoder(&buf)
	enc.SetIndent(2)
	if err := enc.Encode(s); err != nil {
		return File{}, err
	}
	return File{Name: s.Meta.ID + ".ksy", Content: buf.Bytes()}, nil
}
