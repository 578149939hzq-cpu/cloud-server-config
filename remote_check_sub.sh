#!/usr/bin/env bash
set -euo pipefail
curl -k -L --max-time 40 -D - 'https://51.158.103.34/api/v1/client/subscribe?token=ebe3e2fcb3479fe168ae268362bb8270' -o /tmp/subscribe.out
echo '---BODY---'
sed -n '1,40p' /tmp/subscribe.out
