#!/usr/bin/env bash
set -euo pipefail

API_KEY="$(python3 - <<'PY'
import json
from pathlib import Path
print(json.loads(Path('/root/.codex/auth.json').read_text())['OPENAI_API_KEY'])
PY
)"

cd /root/my-codex-project-sync
cc-connect provider add \
  --project my-codex-project-sync \
  --name abaiapi \
  --api-key "$API_KEY" \
  --base-url https://www.abaiapi.top/v1 \
  --model gpt-5.4-mini
cc-connect provider list --project my-codex-project-sync
