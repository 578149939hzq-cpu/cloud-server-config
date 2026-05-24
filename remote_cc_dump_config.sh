#!/usr/bin/env bash
set -euo pipefail
sed -n '1,220p' /root/.cc-connect/config.toml
echo '---'
sed -n '1,220p' /root/.cc-connect/logs/cc-connect.log
