#!/usr/bin/env bash
set -euo pipefail
cd "$(dirname "$0")/.."
docker run --rm -p 8888:8888 -v "$(pwd)":/app -w /app \
  python:3.11-slim sh -lc "
    pip install --no-cache-dir -r requirements.txt &&
    jupyter lab --ip=0.0.0.0 --no-browser --ServerApp.token= --ServerApp.password=
  "
