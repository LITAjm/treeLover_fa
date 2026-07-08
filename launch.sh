#!/bin/bash
# Launch Tree Architect and open browser
SCRIPT_DIR="$(cd "$(dirname "$0")" && pwd)"
cd "$SCRIPT_DIR"

echo "👽 Launching Tree Architect..."
# Check if Next.js dev server is already running on port 3000
if curl -s --connect-timeout 1 http://localhost:3000 >/dev/null; then
    echo "💡 Tree Architect server is already running!"
else
    bash .zscripts/dev.sh
fi

echo "🌐 Opening browser to http://localhost:3000..."
xdg-open "http://localhost:3000" 2>/dev/null || sensible-browser "http://localhost:3000" 2>/dev/null || python3 -m webbrowser "http://localhost:3000" 2>/dev/null

echo ""
echo "💚 Tree Architect is active!"
echo "💡 To stop the server later, run: killall bun"
echo "Press Enter to close this window..."
read
