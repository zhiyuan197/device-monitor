#!/usr/bin/env bash
set -euo pipefail
cd "$(dirname "$0")/.."
JAR="target/device-monitor-0.1.0-SNAPSHOT-all.jar"
if [ ! -f config/demo.properties ]; then
  echo "config/demo.properties is missing. Run the seed-demo mode first:" >&2
  echo "  java -jar $JAR seed-demo" >&2
  exit 1
fi
if [ ! -f config/server.properties ]; then
  cp config/server.properties.example config/server.properties
fi
if [ ! -f "$JAR" ]; then
  bash scripts/verify.sh
fi
mkdir -p .run
java -jar "$JAR" server --config config/server.properties > .run/server.log 2>&1 &
echo $! > .run/server.pid
java -jar "$JAR" simulate --config config/demo.properties --devices 5 --scenario MIXED --duration-seconds 300 > .run/simulator.log 2>&1 &
echo $! > .run/simulator.pid
echo "Demo server and simulator started (PIDs in .run/)."
echo "Start the monitor with: java -jar $JAR monitor --demo --demo-config config/demo.properties"
