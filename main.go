// Command kafka-kaitai generates the Kaitai Struct specs of the Kafka protocol
// from a kafka-clients release.
package main

import (
	"bytes"
	"flag"
	"fmt"
	"io"
	"net/http"
	"os"
	"path/filepath"

	"github.com/conduktor/kafka-kaitai/internal/ksy"
	"github.com/conduktor/kafka-kaitai/internal/schema"
)

const mavenJar = "https://repo1.maven.org/maven2/org/apache/kafka/kafka-clients/%[1]s/kafka-clients-%[1]s.jar"

func main() {
	version := flag.String("kafka", "", "Kafka release to read, such as 4.4.0")
	jar := flag.String("jar", "", "read this kafka-clients jar instead of Maven Central's")
	out := flag.String("out", "spec", "directory to write; its .ksy files are replaced")
	flag.Parse()
	if *version == "" || flag.NArg() > 0 {
		flag.Usage()
		os.Exit(2)
	}
	if err := run(*version, *jar, *out); err != nil {
		fmt.Fprintln(os.Stderr, "kafka-kaitai:", err)
		os.Exit(1)
	}
}

func run(version, jarPath, out string) error {
	jar, err := readJar(version, jarPath)
	if err != nil {
		return err
	}
	messages, err := schema.ReadJar(bytes.NewReader(jar), int64(len(jar)))
	if err != nil {
		return err
	}
	files, err := ksy.Generate(messages, "Apache Kafka "+version)
	if err != nil {
		return err
	}
	if err := replaceSpecs(out, files); err != nil {
		return err
	}
	fmt.Printf("%d specs written to %s\n", len(files), out)
	return nil
}

func readJar(version, path string) ([]byte, error) {
	if path != "" {
		return os.ReadFile(path)
	}
	url := fmt.Sprintf(mavenJar, version)
	resp, err := http.Get(url)
	if err != nil {
		return nil, err
	}
	defer resp.Body.Close()
	if resp.StatusCode != http.StatusOK {
		return nil, fmt.Errorf("%s: %s", url, resp.Status)
	}
	return io.ReadAll(resp.Body)
}

func replaceSpecs(dir string, files []ksy.File) error {
	if err := os.MkdirAll(dir, 0o755); err != nil {
		return err
	}
	stale, err := filepath.Glob(filepath.Join(dir, "*.ksy"))
	if err != nil {
		return err
	}
	for _, path := range stale {
		if err := os.Remove(path); err != nil {
			return err
		}
	}
	for _, f := range files {
		if err := os.WriteFile(filepath.Join(dir, f.Name), f.Content, 0o644); err != nil {
			return err
		}
	}
	return nil
}
