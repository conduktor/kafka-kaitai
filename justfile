# The Kafka release that the committed specs come from.
kafka := "4.4.0"

_default:
    @just --list

# Write spec/ from the kafka-clients jar of Maven Central
generate version=kafka:
    go run . -kafka {{version}}

# Generator tests, then every version of every message against Kafka's own classes
test: _corpus
    go vet ./... && go test ./...
    uv run --quiet conformance/check.py .build/corpus.ndjson .build/python

# Build the specs in other languages, and read the corpus with them
targets +names="java go javascript ruby rust cpp_stl": _corpus
    conformance/targets/targets.sh .build/corpus.ndjson .build/python {{names}}

_corpus:
    mkdir -p .build/python
    mvn -q -f conformance/pom.xml compile exec:java -Dkafka.version={{kafka}} -Dexec.args="$PWD/.build/corpus.ndjson" 2>.build/oracle.log || { cat .build/oracle.log; exit 1; }
    kaitai-struct-compiler --target python --no-auto-read --read-pos --outdir .build/python spec/*.ksy >/dev/null
