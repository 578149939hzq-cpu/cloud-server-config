#!/usr/bin/env bash
set -eo pipefail

cd /root/my-codex-project-sync
source /root/.bashrc

rm -f /tmp/codex_last.txt /tmp/codex_jsonl.txt

set +e
timeout 180 bash -lc "codex exec --json --skip-git-repo-check --dangerously-bypass-approvals-and-sandbox -m gpt-5.4-mini 'Reply with exactly: CODEX_OK' </dev/null" > /tmp/codex_jsonl.txt
rc_json=$?
timeout 180 bash -lc "codex exec --skip-git-repo-check --dangerously-bypass-approvals-and-sandbox -m gpt-5.4-mini -o /tmp/codex_last.txt 'Reply with exactly: CODEX_OK' </dev/null"
rc_out=$?
set -e

echo "RC_JSON=$rc_json"
echo "--- JSONL ---"
sed -n '1,200p' /tmp/codex_jsonl.txt || true
echo
echo "RC_OUT=$rc_out"
echo "--- LAST MESSAGE ---"
cat /tmp/codex_last.txt 2>/dev/null || true
