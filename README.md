# 云端服务器配置

这是当前这台云端 Linux 服务器的运维工具箱目录。

目录目标很明确：

- 保存这台服务器的安装、配置、排障脚本
- 保存飞书移动端使用教程
- 作为后续服务器维护的知识库和操作入口

当前服务器上的对应路径是：

```text
/root/cloud-server-config
```

## 目录结构

### 教程文档

- `README-feishu-codex.md`
  - 飞书 + Codex 的移动端使用教程
  - 包含飞书操作、GitHub 自检、代理自检、三者关系图解

### 核心远程脚本

- `remote_exec.py`
  - 从本地执行远端命令或脚本的辅助工具

- `remote_setup.sh`
  - 早期的整体初始化脚本

- `remote_install_codex.sh`
  - 安装 `codex-cli`

- `remote_configure_codex.sh`
  - 配置 Codex provider / key

- `remote_fix_codex.sh`
  - 修复 Codex 安装或运行异常

- `remote_verify_codex_exec.sh`
  - 验证 Codex 是否能真正执行任务

### 飞书 / cc-connect 相关

- `remote_cc_setup.sh`
- `remote_cc_help.sh`
- `remote_cc_dump_config.sh`
- `remote_cc_config_example.sh`
- `remote_cc_provider_add.sh`
- `remote_cc_provider_help.sh`
- `remote_start_feishu_setup.sh`
- `remote_sync_cc_connect_codex.sh`
- `remote_force_cc_connect_provider_sync.sh`

这些脚本主要负责：

- 安装和检查 `cc-connect`
- 飞书授权
- 对齐飞书侧和终端侧 Codex 配置

### 代理 / Clash 相关

- `remote_configure_clash_and_proxy.sh`

负责：

- 安装和配置 `clash-meta`
- 设置代理环境变量
- 配置 `proxy-on` / `proxy-off` / `proxy-status`

### GitHub / SSH 相关

- `remote_server_sshkey.sh`
- `remote_check_git.sh`
- `remote_check_sub.sh`

负责：

- 服务器 SSH key
- GitHub 连接检查
- 仓库或订阅检查辅助

### 其他

- `sync-projects.ps1`
  - 本地项目同步辅助脚本

- `codex_pkg_check/`
  - Codex 安装包和解包检查目录

## 推荐使用方式

### 在服务器上查看这个目录

```bash
cd /root/cloud-server-config
ls -la
```

### 优先阅读的文档

```text
README.md
README-feishu-codex.md
```

### 最常用的服务器命令

```bash
systemctl status cc-connect
systemctl restart cc-connect
journalctl -u cc-connect -f
systemctl status clash-meta
proxy-status
proxy-on
proxy-off
cd /root/my-codex-project-sync
codex
```

## 推荐维护原则

1. 新增脚本时，命名保持 `remote_*.sh` 风格
2. 重要操作优先补到 README
3. 修改完服务器关键配置后，顺手补知识库说明
4. 移动端能直接复制使用的话术，优先写进 `README-feishu-codex.md`

## 当前定位

这个目录不是业务代码仓库。

它更像是：

- 运维脚本集合
- 服务器配置快照
- 移动端使用手册
- 排障知识库
