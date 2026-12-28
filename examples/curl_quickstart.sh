#!/usr/bin/env bash
# BenchuAPI (本初 API) curl quickstart examples.
# Set BENCHU_API_KEY and BENCHU_MODEL in your shell before running authenticated calls.
set -euo pipefail

BASE="https://benchuapi.com"

# 1. Public live pricing & model list (no auth required)
echo "=== /api/pricing ==="
curl -sS "${BASE}/api/pricing" | head -c 400
echo -e "\n"

# 2. Public 24h availability & latency snapshot (no auth required)
echo "=== /api/perf-metrics/summary?hours=24 ==="
curl -sS "${BASE}/api/perf-metrics/summary?hours=24" | head -c 400
echo -e "\n"

if [[ -z "${BENCHU_API_KEY:-}" || -z "${BENCHU_MODEL:-}" ]]; then
  echo "Set BENCHU_API_KEY and BENCHU_MODEL to run protocol test calls."
  exit 0
fi

# 3. OpenAI-compatible Chat Completions (/v1/chat/completions)
echo "=== OpenAI Chat Completions ==="
curl -sS "${BASE}/v1/chat/completions" \
  -H "Authorization: Bearer ${BENCHU_API_KEY}" \
  -H "Content-Type: application/json" \
  -d "{\"model\":\"${BENCHU_MODEL}\",\"messages\":[{\"role\":\"user\",\"content\":\"Hello!\"}]}"
echo -e "\n"

# 4. Anthropic Messages API (/v1/messages)
echo "=== Anthropic Messages ==="
curl -sS "${BASE}/v1/messages" \
  -H "x-api-key: ${BENCHU_API_KEY}" \
  -H "anthropic-version: 2023-06-01" \
  -H "Content-Type: application/json" \
  -d "{\"model\":\"${BENCHU_MODEL}\",\"max_tokens\":128,\"messages\":[{\"role\":\"user\",\"content\":\"Hello!\"}]}"
echo -e "\n"

# 5. Google Gemini native API (/v1beta/models/{model}:generateContent)
echo "=== Gemini generateContent ==="
curl -sS "${BASE}/v1beta/models/${BENCHU_MODEL}:generateContent" \
  -H "x-goog-api-key: ${BENCHU_API_KEY}" \
  -H "Content-Type: application/json" \
  -d '{"contents":[{"parts":[{"text":"Hello!"}]}]}'
echo -e "\n"