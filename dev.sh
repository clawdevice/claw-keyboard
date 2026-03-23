#!/usr/bin/env bash
set -e

PORT=3000
SCRIPT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"

# Kill any process occupying the port
if pid=$(lsof -ti:"$PORT" 2>/dev/null); then
  echo "Port $PORT is occupied (PID: $pid). Killing..."
  kill -9 $pid 2>/dev/null || true
  sleep 0.5
fi

echo "Dev server running at http://localhost:$PORT"
echo "Press Ctrl+C to stop."
cd "$SCRIPT_DIR"
python3 -m http.server "$PORT" --bind 0.0.0.0
