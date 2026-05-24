set -e
npm uninstall -g @openai/codex || true
rm -rf /usr/local/lib/node_modules/@openai/codex
rm -f /usr/local/bin/codex
npm install -g @openai/codex@0.133.0 --verbose