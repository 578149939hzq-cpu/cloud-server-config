#!/usr/bin/env bash
set -euo pipefail

ROOT_URL='https://www.abaiapi.top/v1'
API_KEY='sk-21f2352deba17929cbf04df96af14576183c11b1df5e8ebb52859b6ac9e78e7c'
SUB_URL='https://51.158.103.34/api/v1/client/subscribe?token=ebe3e2fcb3479fe168ae268362bb8270'

dnf -y install curl wget git unzip tar jq ca-certificates python3-pip socat nodejs npm

mkdir -p /opt/mihomo /etc/mihomo /usr/local/bin

arch="$(uname -m)"
case "$arch" in
  x86_64) asset='mihomo-linux-amd64-v1.19.25.gz' ;;
  aarch64|arm64) asset='mihomo-linux-arm64-v8-v1.19.25.gz' ;;
  *) echo "unsupported arch: $arch" >&2; exit 1 ;;
esac

tmpdir="$(mktemp -d)"
cd "$tmpdir"
curl -fL -o mihomo.gz "https://github.com/MetaCubeX/mihomo/releases/download/v1.19.25/$asset"
gunzip -f mihomo.gz
install -m 0755 mihomo /usr/local/bin/mihomo

cat >/etc/systemd/system/mihomo.service <<'UNIT'
[Unit]
Description=Mihomo (Clash-compatible) Service
After=network-online.target
Wants=network-online.target

[Service]
Type=simple
ExecStart=/usr/local/bin/mihomo -d /etc/mihomo
Restart=always
RestartSec=3
LimitNOFILE=1048576

[Install]
WantedBy=multi-user.target
UNIT

cat >/usr/local/bin/proxy-on <<'ON'
#!/usr/bin/env bash
set -euo pipefail
export http_proxy="http://127.0.0.1:7890"
export https_proxy="http://127.0.0.1:7890"
export all_proxy="socks5://127.0.0.1:7891"
export HTTP_PROXY="$http_proxy"
export HTTPS_PROXY="$https_proxy"
export ALL_PROXY="$all_proxy"
echo "proxy env enabled"
ON
chmod +x /usr/local/bin/proxy-on

cat >/usr/local/bin/proxy-off <<'OFF'
#!/usr/bin/env bash
unset http_proxy https_proxy all_proxy HTTP_PROXY HTTPS_PROXY ALL_PROXY
echo "proxy env disabled"
OFF
chmod +x /usr/local/bin/proxy-off

cat >/etc/mihomo/config.yaml <<EOF
port: 7890
socks-port: 7891
allow-lan: false
mode: global
log-level: info
external-controller: 127.0.0.1:9090
EOF

systemctl daemon-reload
systemctl enable --now mihomo

python3 -m pip install --upgrade codex || npm install -g @openai/codex

mkdir -p ~/.codex
cat > ~/.codex/config.toml <<EOF
model_provider = "custom"
model = "gpt-5.4-mini"
disable_response_storage = true

[model_providers.custom]
name = "custom"
wire_api = "responses"
requires_openai_auth = true
base_url = "$ROOT_URL"
EOF

cat > ~/.codex/auth.json <<EOF
{"OPENAI_API_KEY":"$API_KEY"}
EOF

codex login --with-api-key <<<"$API_KEY" >/dev/null 2>&1 || true

git config --global credential.helper store
git config --global init.defaultBranch main

echo "mihomo ready"
echo "codex ready"
