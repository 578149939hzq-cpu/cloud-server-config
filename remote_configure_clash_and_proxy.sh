#!/usr/bin/env bash
set -euo pipefail

mkdir -p /etc/clash-meta
cp -f /etc/clash-meta/config.yaml "/etc/clash-meta/config.yaml.bak.$(date +%Y%m%d%H%M%S)" 2>/dev/null || true

cat > /etc/clash-meta/config.yaml <<'EOF'
mixed-port: 7890
allow-lan: true
bind-address: '*'
mode: rule
log-level: info
external-controller: '127.0.0.1:9091'
dns:
  enable: true
  ipv6: false
  default-nameserver:
    - 223.5.5.5
    - 119.29.29.29
  enhanced-mode: fake-ip
  fake-ip-range: 198.18.0.1/16
  use-hosts: true
  nameserver:
    - 'https://doh.pub/dns-query'
    - 'https://dns.alidns.com/dns-query'
  fallback:
    - 'https://doh.dns.sb/dns-query#PROXY-AUTO'
    - 'https://dns.cloudflare.com/dns-query#PROXY-AUTO'
    - 'https://dns.twnic.tw/dns-query#PROXY-AUTO'
    - 'tls://8.8.4.4:853#PROXY-AUTO'
  proxy-server-nameserver:
    - 8.8.8.8
    - 1.1.1.1
    - 9.9.9.9
    - 77.88.8.8
    - 94.140.14.14
    - 80.80.80.80
    - 64.6.64.6
    - 168.95.1.1
  fallback-filter:
    geoip: true
    ipcidr:
      - 240.0.0.0/4
      - 0.0.0.0/32

proxies:
  - name: HK-HY2-A
    type: hysteria2
    server: 1.6rguyesfdhvbz.uk
    port: 11010
    sni: 6rguyesfdhvbz.uk
    up: 1000
    down: 1000
    skip-cert-verify: false
    password: 03cc9ad2-f165-4dd5-a59c-67d3c7addfa0
    obfs: salamander
    obfs-password: OTZiZmM2ZTZiZGJmMDNjOA==
  - name: HK-HY2-D
    type: hysteria2
    server: 2.6rguyesfdhvbz.uk
    port: 11010
    up: 1000
    down: 1000
    skip-cert-verify: false
    password: 03cc9ad2-f165-4dd5-a59c-67d3c7addfa0
    obfs: salamander
    obfs-password: OTZiZmM2ZTZiZGJmMDNjOA==
  - name: TW-HY2-A
    type: hysteria2
    server: 1.6rguyesfdhvbz.uk
    port: 12020
    sni: 6rguyesfdhvbz.uk
    up: 1000
    down: 1000
    skip-cert-verify: false
    password: 03cc9ad2-f165-4dd5-a59c-67d3c7addfa0
    obfs: salamander
    obfs-password: OTZiZmM2ZTZiZGJmMDNjOA==
  - name: TW-HY2-D
    type: hysteria2
    server: 2.6rguyesfdhvbz.uk
    port: 12020
    up: 1000
    down: 1000
    skip-cert-verify: false
    password: 03cc9ad2-f165-4dd5-a59c-67d3c7addfa0
    obfs: salamander
    obfs-password: OTZiZmM2ZTZiZGJmMDNjOA==
  - name: JP-HY2-A
    type: hysteria2
    server: 1.6rguyesfdhvbz.uk
    port: 14030
    sni: 6rguyesfdhvbz.uk
    up: 1000
    down: 1000
    skip-cert-verify: false
    password: 03cc9ad2-f165-4dd5-a59c-67d3c7addfa0
    obfs: salamander
    obfs-password: OTZiZmM2ZTZiZGJmMDNjOA==
  - name: JP-HY2-D
    type: hysteria2
    server: 2.6rguyesfdhvbz.uk
    port: 14030
    up: 1000
    down: 1000
    skip-cert-verify: false
    password: 03cc9ad2-f165-4dd5-a59c-67d3c7addfa0
    obfs: salamander
    obfs-password: OTZiZmM2ZTZiZGJmMDNjOA==
  - name: SG-HY2-A
    type: hysteria2
    server: 1.6rguyesfdhvbz.uk
    port: 15040
    sni: 6rguyesfdhvbz.uk
    up: 1000
    down: 1000
    skip-cert-verify: false
    password: 03cc9ad2-f165-4dd5-a59c-67d3c7addfa0
    obfs: salamander
    obfs-password: OTZiZmM2ZTZiZGJmMDNjOA==
  - name: SG-HY2-D
    type: hysteria2
    server: 2.6rguyesfdhvbz.uk
    port: 15040
    up: 1000
    down: 1000
    skip-cert-verify: false
    password: 03cc9ad2-f165-4dd5-a59c-67d3c7addfa0
    obfs: salamander
    obfs-password: OTZiZmM2ZTZiZGJmMDNjOA==
  - name: US-HY2-F
    type: hysteria2
    server: usa1.6rguyesfdhvbz.uk
    port: 11000
    sni: 6rguyesfdhvbz.uk
    up: 1000
    down: 1000
    skip-cert-verify: false
    password: 03cc9ad2-f165-4dd5-a59c-67d3c7addfa0
    obfs: salamander
    obfs-password: OTZiZmM2ZTZiZGJmMDNjOA==
  - name: US-HY2-G
    type: hysteria2
    server: usa2.6rguyesfdhvbz.uk
    port: 11000
    sni: 6rguyesfdhvbz.uk
    up: 1000
    down: 1000
    skip-cert-verify: false
    password: 03cc9ad2-f165-4dd5-a59c-67d3c7addfa0
    obfs: salamander
    obfs-password: OTZiZmM2ZTZiZGJmMDNjOA==
  - name: US-HY2-H
    type: hysteria2
    server: usa3.6rguyesfdhvbz.uk
    port: 11000
    sni: 6rguyesfdhvbz.uk
    up: 1000
    down: 1000
    skip-cert-verify: false
    password: 03cc9ad2-f165-4dd5-a59c-67d3c7addfa0
    obfs: salamander
    obfs-password: OTZiZmM2ZTZiZGJmMDNjOA==
  - name: US-HY2-I
    type: hysteria2
    server: usa4.6rguyesfdhvbz.uk
    port: 11000
    sni: 6rguyesfdhvbz.uk
    up: 1000
    down: 1000
    skip-cert-verify: false
    password: 03cc9ad2-f165-4dd5-a59c-67d3c7addfa0
    obfs: salamander
    obfs-password: OTZiZmM2ZTZiZGJmMDNjOA==
  - name: US-HY2-J
    type: hysteria2
    server: usa5.6rguyesfdhvbz.uk
    port: 11000
    sni: 6rguyesfdhvbz.uk
    up: 1000
    down: 1000
    skip-cert-verify: false
    password: 03cc9ad2-f165-4dd5-a59c-67d3c7addfa0
    obfs: salamander
    obfs-password: OTZiZmM2ZTZiZGJmMDNjOA==
  - name: USHOME-HY2-A
    type: hysteria2
    server: usa.6rguyesfdhvbz.uk
    port: 29348
    sni: 6rguyesfdhvbz.uk
    up: 1000
    down: 1000
    skip-cert-verify: false
    password: 03cc9ad2-f165-4dd5-a59c-67d3c7addfa0
    obfs: salamander
    obfs-password: OTZiZmM2ZTZiZGJmMDNjOA==
  - name: HK-ANYTLS-B
    type: anytls
    server: 1.6rguyesfdhvbz.uk
    port: 52096
    password: 03cc9ad2-f165-4dd5-a59c-67d3c7addfa0
    udp: true
  - name: HK-ANYTLS-C
    type: anytls
    server: 2.6rguyesfdhvbz.uk
    port: 52096
    password: 03cc9ad2-f165-4dd5-a59c-67d3c7addfa0
    udp: true
  - name: US-ANYTLS-A
    type: anytls
    server: usa1.6rguyesfdhvbz.uk
    port: 23489
    password: 03cc9ad2-f165-4dd5-a59c-67d3c7addfa0
    udp: true
  - name: US-ANYTLS-B
    type: anytls
    server: usa2.6rguyesfdhvbz.uk
    port: 23489
    password: 03cc9ad2-f165-4dd5-a59c-67d3c7addfa0
    udp: true
  - name: US-ANYTLS-C
    type: anytls
    server: usa3.6rguyesfdhvbz.uk
    port: 23489
    password: 03cc9ad2-f165-4dd5-a59c-67d3c7addfa0
    udp: true
  - name: US-ANYTLS-D
    type: anytls
    server: usa4.6rguyesfdhvbz.uk
    port: 23489
    password: 03cc9ad2-f165-4dd5-a59c-67d3c7addfa0
    udp: true
  - name: US-ANYTLS-E
    type: anytls
    server: usa5.6rguyesfdhvbz.uk
    port: 23489
    password: 03cc9ad2-f165-4dd5-a59c-67d3c7addfa0
    udp: true
  - name: TW-ANYTLS-B
    type: anytls
    server: 1.6rguyesfdhvbz.uk
    port: 12344
    password: 03cc9ad2-f165-4dd5-a59c-67d3c7addfa0
    udp: true
  - name: TW-ANYTLS-C
    type: anytls
    server: 2.6rguyesfdhvbz.uk
    port: 12344
    password: 03cc9ad2-f165-4dd5-a59c-67d3c7addfa0
    udp: true
  - name: JP-ANYTLS-B
    type: anytls
    server: 1.6rguyesfdhvbz.uk
    port: 25223
    password: 03cc9ad2-f165-4dd5-a59c-67d3c7addfa0
    udp: true
  - name: JP-ANYTLS-C
    type: anytls
    server: 2.6rguyesfdhvbz.uk
    port: 25223
    password: 03cc9ad2-f165-4dd5-a59c-67d3c7addfa0
    udp: true
  - name: SG-ANYTLS-B
    type: anytls
    server: 1.6rguyesfdhvbz.uk
    port: 12466
    password: 03cc9ad2-f165-4dd5-a59c-67d3c7addfa0
    udp: true
  - name: SG-ANYTLS-C
    type: anytls
    server: 2.6rguyesfdhvbz.uk
    port: 12466
    password: 03cc9ad2-f165-4dd5-a59c-67d3c7addfa0
    udp: true

proxy-groups:
  - name: PROXY-AUTO
    type: url-test
    url: 'http://www.gstatic.com/generate_204'
    interval: 3600
    proxies:
      - HK-HY2-A
      - HK-HY2-D
      - TW-HY2-A
      - TW-HY2-D
      - JP-HY2-A
      - JP-HY2-D
      - SG-HY2-A
      - SG-HY2-D
      - US-HY2-F
      - US-HY2-G
      - US-HY2-H
      - US-HY2-I
      - US-HY2-J
      - USHOME-HY2-A
      - HK-ANYTLS-B
      - HK-ANYTLS-C
      - US-ANYTLS-A
      - US-ANYTLS-B
      - US-ANYTLS-C
      - US-ANYTLS-D
      - US-ANYTLS-E
      - TW-ANYTLS-B
      - TW-ANYTLS-C
      - JP-ANYTLS-B
      - JP-ANYTLS-C
      - SG-ANYTLS-B
      - SG-ANYTLS-C

rules:
  - MATCH,PROXY-AUTO
EOF

mkdir -p /root/.config/clash /etc/systemd/system/cc-connect.service.d

cat > /root/.config/clash/proxy-env.sh <<'EOF'
export http_proxy=http://127.0.0.1:7890
export https_proxy=http://127.0.0.1:7890
export HTTP_PROXY=http://127.0.0.1:7890
export HTTPS_PROXY=http://127.0.0.1:7890
export all_proxy=socks5h://127.0.0.1:7890
export ALL_PROXY=socks5h://127.0.0.1:7890
export no_proxy=127.0.0.1,localhost,::1
export NO_PROXY=127.0.0.1,localhost,::1
EOF

cp /root/.config/clash/proxy-env.sh /root/.config/clash/proxy-env.on

cat > /root/.config/clash/proxy-systemd.env <<'EOF'
HTTP_PROXY=http://127.0.0.1:7890
HTTPS_PROXY=http://127.0.0.1:7890
ALL_PROXY=socks5h://127.0.0.1:7890
NO_PROXY=127.0.0.1,localhost,::1
EOF

cp /root/.config/clash/proxy-systemd.env /root/.config/clash/proxy-systemd.on

cat > /etc/systemd/system/cc-connect.service.d/proxy.conf <<'EOF'
[Service]
EnvironmentFile=-/root/.config/clash/proxy-systemd.env
EOF

sed -i '/### clash proxy helpers ###/,/### end clash proxy helpers ###/d' /root/.bashrc 2>/dev/null || true
cat >> /root/.bashrc <<'EOF'
### clash proxy helpers ###
if [ -f /root/.config/clash/proxy-env.sh ]; then
  . /root/.config/clash/proxy-env.sh
fi

proxy-on() {
  cp /root/.config/clash/proxy-env.on /root/.config/clash/proxy-env.sh
  cp /root/.config/clash/proxy-systemd.on /root/.config/clash/proxy-systemd.env
  . /root/.config/clash/proxy-env.sh
  curl --noproxy '*' -fsS -X PATCH http://127.0.0.1:9091/configs \
    -H 'Content-Type: application/json' \
    -d '{"mode":"rule"}' >/dev/null 2>&1 || true
  systemctl daemon-reload >/dev/null 2>&1 || true
  systemctl restart cc-connect >/dev/null 2>&1 || true
  echo "Proxy enabled: http://127.0.0.1:7890"
}

proxy-off() {
  cat > /root/.config/clash/proxy-env.sh <<'EOF2'
# proxy disabled
EOF2
  unset http_proxy https_proxy HTTP_PROXY HTTPS_PROXY all_proxy ALL_PROXY no_proxy NO_PROXY
  curl --noproxy '*' -fsS -X PATCH http://127.0.0.1:9091/configs \
    -H 'Content-Type: application/json' \
    -d '{"mode":"direct"}' >/dev/null 2>&1 || true
  : > /root/.config/clash/proxy-systemd.env
  systemctl daemon-reload >/dev/null 2>&1 || true
  systemctl restart cc-connect >/dev/null 2>&1 || true
  echo "Proxy disabled"
}

proxy-status() {
  echo "=== env ==="
  env | grep -i '_proxy' | sort || true
  echo "=== clash mode ==="
  curl --noproxy '*' -fsS http://127.0.0.1:9091/configs 2>/dev/null || true
  echo
  echo "=== selected group ==="
  curl --noproxy '*' -fsS http://127.0.0.1:9091/proxies/PROXY-AUTO 2>/dev/null || true
  echo
}
### end clash proxy helpers ###
EOF

cat > /root/.bash_profile <<'EOF'
if [ -f ~/.bashrc ]; then
  . ~/.bashrc
fi
EOF

systemctl daemon-reload
systemctl restart clash-meta
sleep 8

echo "=== clash service ==="
systemctl status clash-meta --no-pager -l | sed -n '1,80p'
echo "---"
echo "=== controller configs ==="
curl -fsS http://127.0.0.1:9091/configs || true
echo
echo "---"
echo "=== proxy group ==="
curl -fsS http://127.0.0.1:9091/proxies/PROXY-AUTO || true
echo
echo "---"
echo "=== quick proxy test ==="
HTTPS_PROXY=http://127.0.0.1:7890 HTTP_PROXY=http://127.0.0.1:7890 \
curl -I --max-time 30 https://www.google.com 2>&1 | sed -n '1,40p' || true
