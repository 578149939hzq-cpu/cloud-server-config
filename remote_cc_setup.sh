#!/usr/bin/env bash
set -euo pipefail

WORKDIR=/root/my-codex-project-sync
CFG_DIR=/root/.cc-connect
CFG_FILE="$CFG_DIR/config.toml"

mkdir -p "$CFG_DIR"
cat > "$CFG_FILE" <<EOF
[log]
level = "info"

[[projects]]
name = "my-codex-project-sync"
work_dir = "$WORKDIR"

[projects.agent]
type = "codex"
mode = "suggest"

[[providers]]
name = "abaiapi"
api_key = "${OPENAI_API_KEY}"
base_url = "https://www.abaiapi.top/v1"
agent_types = ["codex"]
EOF

cd "$WORKDIR"
cc-connect config path
echo '---CONFIG---'
cat "$CFG_FILE"
