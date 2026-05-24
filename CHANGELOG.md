# Changelog

All notable changes to this cloud server config toolkit should be recorded here.

## 2026-05-24

### Added

- Initial server config toolkit directory at `/root/cloud-server-config`
- Top-level `README.md` as the toolkit index
- `README-feishu-codex.md` as the mobile usage knowledge base
- Knowledge-base V1 design spec under `docs/superpowers/specs/`
- Domain documentation skeleton under `docs/`
- Remote helper scripts for:
  - Codex installation and repair
  - cc-connect setup and sync
  - Clash / proxy configuration
  - Git / SSH / GitHub checks

### Configured

- Codex CLI installed and working on the server
- Codex provider configured to use `https://www.abaiapi.top/v1`
- Clash Meta installed and configured
- Proxy helpers enabled: `proxy-on`, `proxy-off`, `proxy-status`
- cc-connect installed and connected to Feishu
- Feishu-side Codex config aligned with terminal-side Codex:
  - provider: `abaiapi`
  - model: `gpt-5.5`
  - reasoning effort: `xhigh`

### Synced

- Local `云端服务器配置` project synchronized to `/root/cloud-server-config`

### Initialized

- Git repository initialized in `/root/cloud-server-config`
- Initial commit created:
  - `9e8aeb6 Initialize cloud server config toolkit`
