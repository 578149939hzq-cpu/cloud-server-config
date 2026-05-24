#!/usr/bin/env bash
set -euo pipefail

CFG=/root/.cc-connect/config.toml
test -f "$CFG"

python3 - <<'PY'
from pathlib import Path

path = Path("/root/.cc-connect/config.toml")
text = path.read_text(encoding="utf-8")

if '[[projects]]\n  name = "my-codex-project-sync"\n' in text and '  provider = "abaiapi"\n' not in text:
    text = text.replace(
        '[[projects]]\n  name = "my-codex-project-sync"\n  model = "gpt-5.5"\n  reasoning_effort = "xhigh"\n',
        '[[projects]]\n  name = "my-codex-project-sync"\n  model = "gpt-5.5"\n  reasoning_effort = "xhigh"\n  provider = "abaiapi"\n',
        1,
    )

text = text.replace('      model = "gpt-5.4-mini"', '      model = "gpt-5.5"')

path.write_text(text, encoding="utf-8")
PY

systemctl restart cc-connect
sleep 4

printf 'CONFIG\n'
sed -n '1,120p' "$CFG"
printf '\nSTATUS\n'
systemctl status cc-connect --no-pager -l 2>&1 | sed -n '1,120p'
printf '\nJOURNAL\n'
journalctl -u cc-connect -n 30 --no-pager -l 2>&1 | sed -n '1,120p'
