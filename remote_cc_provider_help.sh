#!/usr/bin/env bash
set -euo pipefail
cc-connect provider add --help | sed -n '1,220p'
