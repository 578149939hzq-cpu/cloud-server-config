#!/usr/bin/env bash
set -euo pipefail
cc-connect config example | sed -n '1,260p'
