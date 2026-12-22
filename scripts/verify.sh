#!/usr/bin/env bash
set -euo pipefail
cd "$(dirname "$0")/.."
mvn -B clean verify
JAR="target/device-monitor-0.1.0-SNAPSHOT-all.jar"
test -f "$JAR"
java -jar "$JAR" | grep -q "Device Monitor application is ready"
echo "Build verification passed: $JAR"
