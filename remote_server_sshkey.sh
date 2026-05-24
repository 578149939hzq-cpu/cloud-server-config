#!/usr/bin/env bash
set -euo pipefail
mkdir -p /root/.ssh
chmod 700 /root/.ssh
if [ ! -f /root/.ssh/id_ed25519 ]; then
  ssh-keygen -t ed25519 -C 'root@36.137.145.45' -f /root/.ssh/id_ed25519 -N ''
fi
cat /root/.ssh/id_ed25519.pub
