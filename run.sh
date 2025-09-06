#!/usr/bin/env bash
set -e

PORT=${1:-8000}
SCRIPT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
cd "$SCRIPT_DIR"

python3 -m http.server "$PORT" >/tmp/cells_server.log 2>&1 &
SERVER_PID=$!
trap "kill $SERVER_PID" EXIT

sleep 1
URL="http://localhost:${PORT}/index.html"

if command -v xdg-open >/dev/null; then
  xdg-open "$URL" >/dev/null 2>&1 &
elif command -v open >/dev/null; then
  open "$URL" &
else
  echo "Open $URL in your browser."
fi

wait $SERVER_PID
