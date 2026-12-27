#!/usr/bin/env bash
set -euo pipefail
echo "=== Support.AI macOS setup ==="
command -v node >/dev/null || { echo "Install Node.js 20+ from https://nodejs.org/"; exit 1; }
npm install
if command -v ollama >/dev/null; then
  ollama pull qwen2.5:3b
else
  echo "Install Ollama from https://ollama.com/download/macOS to enable local AI."
fi
echo "Setup complete. Start with: npm run dev"
