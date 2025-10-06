#!/usr/bin/env bash
set -euo pipefail
cd "$(dirname "$0")/.."

if [[ $# -lt 1 ]]; then
  echo "Usage: $0 <input-path>"
  echo "  <input-path>: directory with your hist files or a .zip"
  exit 1
fi

INPUT=$(realpath "$1")

docker run --rm \
  -v "$INPUT":/mnt/input:ro \
  -v "$(pwd)/outputs":/app/outputs \
  dwh-solution:latest \
  -p input_path /mnt/input -p output_dir /app/outputs
