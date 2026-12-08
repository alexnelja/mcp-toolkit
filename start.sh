#!/bin/bash
# Start MCP Toolkit server locally (127.0.0.1 only; public tunnel disabled)
# Usage: ./start.sh

set -e

SCRIPT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
HOST="127.0.0.1"
PORT=8100
PYTHON="/Library/Frameworks/Python.framework/Versions/3.11/bin/python3"

# Kill any existing instances
kill $(lsof -ti:$PORT) 2>/dev/null || true
sleep 1

echo "Starting MCP Toolkit server on http://${HOST}:${PORT}..."
cd "$SCRIPT_DIR"
$PYTHON -m fastmcp run server.py -t streamable-http --host "$HOST" --port $PORT &
SERVER_PID=$!
sleep 3

echo "Server running (PID $SERVER_PID)"
echo "  Local:  http://${HOST}:${PORT}/mcp"
echo ""
echo "Public unauthenticated cloudflared tunnel auto-launch has been disabled."
echo "Use stdio (Claude Desktop / Claude Code) or an authenticated reverse proxy."
echo "Press Ctrl+C to stop"

trap "kill $SERVER_PID 2>/dev/null; exit 0" INT TERM
wait
