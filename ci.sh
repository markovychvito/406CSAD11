#!/usr/bin/env bash
set -euo pipefail

mvn -B clean verify

if [[ ! -f target/hello.jar ]]; then
    echo "Expected target/hello.jar after Maven build." >&2
    exit 1
fi

output=$(java -jar target/hello.jar)
if [[ "$output" != "Hello World" ]]; then
    echo "Expected exact stdout 'Hello World', got: $output" >&2
    exit 1
fi

echo "Build and JAR output verified."
