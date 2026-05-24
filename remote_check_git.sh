#!/usr/bin/env bash
set -euo pipefail
export http_proxy='http://127.0.0.1:7890'
export https_proxy='http://127.0.0.1:7890'
export all_proxy='socks5://127.0.0.1:7891'
export HTTP_PROXY="$http_proxy"
export HTTPS_PROXY="$https_proxy"
export ALL_PROXY="$all_proxy"
git ls-remote https://github.com/578149939hzq-cpu/my-codex-project-sync.git | head -n 5
