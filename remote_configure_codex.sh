#!/usr/bin/env bash
set -euo pipefail

API_KEY='sk-21f2352deba17929cbf04df96af14576183c11b1df5e8ebb52859b6ac9e78e7c'
BASE_URL='https://www.abaiapi.top/v1'

mkdir -p /root/.codex
cat >/root/.codex/config.toml <<EOF
model_provider = "custom"
model = "gpt-5.4-mini"
disable_response_storage = true

[model_providers.custom]
name = "custom"
wire_api = "responses"
requires_openai_auth = true
base_url = "$BASE_URL"
EOF

cat >/root/.codex/auth.json <<EOF
{"OPENAI_API_KEY":"$API_KEY"}
EOF

printf '%s' "$API_KEY" | codex login --with-api-key >/dev/null 2>&1 || true
command -v codex
codex login status
echo '---CONFIG---'
cat /root/.codex/config.toml
echo '---AUTH---'
cat /root/.codex/auth.json
