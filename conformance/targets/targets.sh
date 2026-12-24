#!/usr/bin/env bash
# Compiles the specs to each given target, then the result with the toolchain of the language: the
# Kaitai compiler can succeed and still write code that does not build. Languages with a reader also
# run it, and must read the same as Python.
#
# usage: targets.sh <corpus.ndjson> <python parsers> <target>...
set -uo pipefail

here=$(cd "$(dirname "$0")" && pwd)
spec=$here/../../spec
runtime=0.11.0
work=$(mktemp -d)
trap 'rm -rf "$work"' EXIT

uv run --quiet "$here/reader.py" "$1" "$2" "$work/input" >"$work/expected" || exit 1
shift 2

# Each function runs in its own directory, with the parsers in ./out.
java_target() {
  mvn -q dependency:copy -Dartifact=io.kaitai:kaitai-struct-runtime:0.11 -DoutputDirectory="$PWD/lib"
  javac -nowarn -d classes -cp 'lib/*' $(find out -name '*.java') "$here/Reader.java" &&
    java -cp 'lib/*:classes' Reader ../input >actual
}
go_target() {
  cp "$here"/go/* . && mv out/kafka . && go build ./... && go run . ../input >actual
}
# A JavaScript number is exact up to 53 bits only, so round what Python read in the same way.
javascript_target() {
  npm install --silent --no-save kaitai-struct@0.11 &&
    node -p 'fs.readFileSync("../expected", "utf8").trimEnd().replace(/\d{16,}/g, (n) => Number(n))' >expected &&
    cp "$here/reader.js" . && NODE_PATH=node_modules node reader.js ./out ../input >actual
}
ruby_target() {
  gem install --silent --no-document --install-dir gems kaitai-struct -v 0.11 &&
    GEM_PATH=gems ruby "$here/reader.rb" "$PWD/out" ../input >actual
}
rust_target() {
  cargo init --quiet --name reader && mv out src/kafka && cp "$here/reader.rs" src/main.rs &&
    cargo add --quiet --git https://github.com/kaitai-io/kaitai_struct_rust_runtime --tag "v$runtime" kaitai &&
    modules=$(cd src/kafka && for f in *.rs; do echo "pub mod ${f%.rs};"; done) &&
    echo "$modules" >src/kafka/mod.rs &&
    cargo run --quiet -- ../input >actual
}
csharp_target() {
  cat >reader.csproj <<'XML'
<Project Sdk="Microsoft.NET.Sdk">
  <PropertyGroup><TargetFramework>net8.0</TargetFramework><OutputType>Library</OutputType></PropertyGroup>
  <ItemGroup><PackageReference Include="KaitaiStruct.Runtime.CSharp" Version="0.11.0" /></ItemGroup>
</Project>
XML
  dotnet build -nologo -v quiet
}
cpp_stl_target() {
  git clone --quiet --depth 1 --branch 0.11 https://github.com/kaitai-io/kaitai_struct_cpp_stl_runtime.git runtime &&
    ls out/*.cpp | xargs -P 4 -n 16 "${CXX:-c++}" -std=c++11 -w -fsyntax-only -DKS_STR_ENCODING_NONE -Iruntime -Iout
}
php_target() { find out -name '*.php' -print0 | xargs -0 -n1 php -l; }

run() (
  mkdir "$work/$1" && cd "$work/$1" || exit 1
  {
    kaitai-struct-compiler --target "$1" --cpp-standard 11 --go-package kafka \
      --java-package io.conduktor.kaitai.kafka --outdir out "$spec"/*.ksy &&
      "$1_target" && { [ ! -f actual ] || diff "$([ -f expected ] && echo expected || echo ../expected)" actual; }
  } >log 2>&1
  status=$?
  if [ $status = 0 ]; then
    echo "$1: $([ -f actual ] && echo "reads $(wc -l <actual | tr -d ' ') messages like Python" || echo builds)"
  else
    echo "$1: FAILED"
    grep -v residual log | tail -30
  fi
  exit $status
)

for target in "$@"; do run "$target" & done
failed=0
for _ in "$@"; do wait -n || failed=1; done
exit $failed
