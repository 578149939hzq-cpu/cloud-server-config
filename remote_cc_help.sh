#!/usr/bin/env bash
set -euo pipefail
command -v cc-connect
cc-connect --help | sed -n '1,140p'
