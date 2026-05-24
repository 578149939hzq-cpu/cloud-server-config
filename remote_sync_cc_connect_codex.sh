#!/usr/bin/env bash
set -euo pipefail

CFG=/root/.cc-connect/config.toml

test -f "$CFG"

# Align project-level Codex defaults with /root/.codex/config.toml.
perl -0pi -e 's/(\[\[projects\]\]\n  name = "my-codex-project-sync"\n)(?:  model = ".*"\n)?(?:  reasoning_effort = ".*"\n)?/$1  model = "gpt-5.5"\n  reasoning_effort = "xhigh"\n/s' "$CFG"

# Align the configured provider default model.
perl -0pi -e 's/(base_url = "https:\/\/www\.abaiapi\.top\/v1"\n  )model = ".*"/${1}model = "gpt-5.5"/s' "$CFG"

systemctl restart cc-connect
sleep 4

printf 'CONFIG\n'
sed -n '1,120p' "$CFG"
printf '\nSTATUS\n'
systemctl status cc-connect --no-pager -l 2>&1 | sed -n '1,120p'
printf '\nJOURNAL\n'
journalctl -u cc-connect -n 40 --no-pager -l 2>&1 | sed -n '1,120p'
