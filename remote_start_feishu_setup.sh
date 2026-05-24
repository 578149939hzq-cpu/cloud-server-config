#!/usr/bin/env bash
set -euo pipefail

systemctl stop cc-connect || true
pkill -f '/usr/local/lib/node_modules/cc-connect/bin/cc-connect feishu setup' 2>/dev/null || true

rm -f /root/.cc-connect/feishu-setup.log /root/.cc-connect/feishu-setup.pid /root/.cc-connect/feishu-setup.png

nohup /usr/local/lib/node_modules/cc-connect/bin/cc-connect feishu setup \
  --project my-codex-project-sync \
  --timeout 600 \
  --qr-image /root/.cc-connect/feishu-setup.png \
  >/root/.cc-connect/feishu-setup.log 2>&1 </dev/null &

echo $! >/root/.cc-connect/feishu-setup.pid
sleep 4

printf 'PID:'
cat /root/.cc-connect/feishu-setup.pid
printf '\nPS\n'
ps -ef | grep 'cc-connect feishu setup' | grep -v grep || true
printf '\nLOG\n'
sed -n '1,120p' /root/.cc-connect/feishu-setup.log 2>/dev/null || true
printf '\nFILES\n'
ls -l /root/.cc-connect/feishu-setup.* 2>/dev/null || true
