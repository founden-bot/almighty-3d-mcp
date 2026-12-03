#!/usr/bin/env bash
set -euo pipefail

ENDPOINT="${1:-https://almighty.you/api/mcp}"

echo "1. initialize"
curl -fsS -X POST "$ENDPOINT" \
  -H "Content-Type: application/json" \
  -d '{"jsonrpc":"2.0","id":1,"method":"initialize","params":{"protocolVersion":"2025-03-26","capabilities":{},"clientInfo":{"name":"curl-smoke","version":"1.0"}}}' | head -c 400
echo -e "\n"

echo "2. tools/list"
curl -fsS -X POST "$ENDPOINT" \
  -H "Content-Type: application/json" \
  -d '{"jsonrpc":"2.0","id":2,"method":"tools/list","params":{}}' | head -c 400
echo -e "\n"

echo "3. tools/call recommend_3d_pipeline"
curl -fsS -X POST "$ENDPOINT" \
  -H "Content-Type: application/json" \
  -d '{"jsonrpc":"2.0","id":3,"method":"tools/call","params":{"name":"recommend_3d_pipeline","arguments":{"source_format":"glb","target_engine":"unity"}}}' | head -c 500
echo ""
