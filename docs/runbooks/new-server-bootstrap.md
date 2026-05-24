# 新服务器初始化

## 目标

把一台新服务器整理到可以跑 Codex、代理、GitHub 和飞书桥接的状态。

## 最小顺序

1. 基础系统更新
2. 安装 Codex CLI
3. 配置 Codex provider
4. 安装并验证 Clash
5. 配置 GitHub SSH
6. 安装并验证 cc-connect
7. 克隆业务仓库并校验工作目录

## 配套脚本

- `remote_install_codex.sh`
- `remote_configure_codex.sh`
- `remote_configure_clash_and_proxy.sh`
- `remote_server_sshkey.sh`
- `remote_cc_setup.sh`
