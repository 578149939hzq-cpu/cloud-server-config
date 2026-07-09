# 个人技术知识库 / 云端服务器配置

这个仓库现在同时承担两件事：

1. 保存历史云端服务器的远程脚本和运维资产
2. 作为我的第一版 Markdown 技术知识库主仓库

服务器已不再作为当前同步链路的一部分。下面路径只保留为历史记录：

```text
/root/cloud-server-config
```

## 主入口

### 服务器维护

- [服务器维护总览](docs/server/README.md)
- [Codex CLI 配置](docs/server/codex-cli.md)
- [Clash / 代理](docs/server/clash-proxy.md)
- [cc-connect / 飞书桥接](docs/server/cc-connect.md)

### 手机 / 飞书使用

- [移动端总览](docs/mobile/README.md)
- [飞书 + Codex 长文手册](README-feishu-codex.md)
- [移动工作流](docs/mobile/mobile-workflow.md)
- [安卓 Obsidian 使用](docs/mobile/obsidian-android.md)
- [我的知识库日常使用说明](docs/mobile/daily-knowledge-workflow.md)
- [安卓 + Windows 免费同步方案](docs/mobile/obsidian-syncthing-setup.md)

### 项目知识

- [项目总览](docs/projects/README.md)
- [cloud-server-config 项目说明](docs/projects/cloud-server-config.md)

### 操作手册

- [操作手册总览](docs/runbooks/README.md)
- [新服务器初始化](docs/runbooks/new-server-bootstrap.md)
- [Codex 诊断](docs/runbooks/codex-diagnosis.md)
- [知识库同步手册](docs/runbooks/knowledge-base-sync.md)

## 根目录脚本索引

### Codex

- `remote_install_codex.sh`
- `remote_configure_codex.sh`
- `remote_fix_codex.sh`
- `remote_verify_codex_exec.sh`

### 飞书 / cc-connect

- `remote_cc_setup.sh`
- `remote_sync_cc_connect_codex.sh`
- `remote_force_cc_connect_provider_sync.sh`
- `remote_start_feishu_setup.sh`

### 代理 / Clash

- `remote_configure_clash_and_proxy.sh`

### GitHub / SSH

- `remote_server_sshkey.sh`
- `remote_check_git.sh`
- `remote_check_sub.sh`

## GitHub Pages

公开导航页单独放在 `site/`，只放安全的目录信息和入口说明，不放任何密钥、代理订阅或真实登录凭据。

## 使用约定

1. 长期知识写入 `docs/`
2. 根目录主要保留脚本、索引和少量顶层说明
3. 不把任何敏感信息写进公开页面或公开仓库内容
4. 当前主同步链路是电脑 Obsidian 和手机 Obsidian 之间通过 Syncthing 同步
