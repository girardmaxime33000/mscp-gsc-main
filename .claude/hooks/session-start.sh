#!/bin/bash
set -euo pipefail

# Only run in remote environments (Claude Code on the web)
if [ "${CLAUDE_CODE_REMOTE:-}" != "true" ]; then
  exit 0
fi

# Install Python dependencies for the MCP Google Search Console server
echo "Installing Python dependencies for MCP Google Search Console..."
pip install -q -r requirements.txt

echo "Dependencies installed successfully!"
