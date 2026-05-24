# Personal Knowledge Base V1 Implementation Plan

> **For agentic workers:** REQUIRED SUB-SKILL: Use superpowers:subagent-driven-development (recommended) or superpowers:executing-plans to implement this plan task-by-task. Steps use checkbox (`- [ ]`) syntax for tracking.

**Goal:** 将 `D:\UserData\Documents\云端服务器配置` 整理成第一版个人技术知识库主仓库，保留现有远程脚本能力，补齐 `docs/` 分区结构，并增加一个只公开导航信息的 GitHub Pages 首页。

**Architecture:** 仓库根目录继续保留脚本与总入口文档，长期知识内容按领域沉淀到 `docs/server`、`docs/mobile`、`docs/projects`、`docs/runbooks`、`docs/templates`。公开站点单独放在 `site/`，并通过一个轻量的 GitHub Pages Actions 工作流发布，从而保留 `site/` 目录而不把整个仓库直接当成站点源。

**Tech Stack:** Markdown, Git, PowerShell, Obsidian, GitHub Pages, GitHub Actions (Pages + Jekyll build)

---

## File Map

### Create

- `D:\UserData\Documents\云端服务器配置\docs\server\README.md`
- `D:\UserData\Documents\云端服务器配置\docs\server\inventory.md`
- `D:\UserData\Documents\云端服务器配置\docs\server\codex-cli.md`
- `D:\UserData\Documents\云端服务器配置\docs\server\clash-proxy.md`
- `D:\UserData\Documents\云端服务器配置\docs\server\cc-connect.md`
- `D:\UserData\Documents\云端服务器配置\docs\server\github-ssh.md`
- `D:\UserData\Documents\云端服务器配置\docs\mobile\README.md`
- `D:\UserData\Documents\云端服务器配置\docs\mobile\feishu.md`
- `D:\UserData\Documents\云端服务器配置\docs\mobile\connectbot.md`
- `D:\UserData\Documents\云端服务器配置\docs\mobile\mobile-workflow.md`
- `D:\UserData\Documents\云端服务器配置\docs\projects\README.md`
- `D:\UserData\Documents\云端服务器配置\docs\projects\cloud-server-config.md`
- `D:\UserData\Documents\云端服务器配置\docs\runbooks\README.md`
- `D:\UserData\Documents\云端服务器配置\docs\runbooks\new-server-bootstrap.md`
- `D:\UserData\Documents\云端服务器配置\docs\runbooks\codex-diagnosis.md`
- `D:\UserData\Documents\云端服务器配置\docs\runbooks\proxy-troubleshooting.md`
- `D:\UserData\Documents\云端服务器配置\docs\runbooks\feishu-bot-troubleshooting.md`
- `D:\UserData\Documents\云端服务器配置\docs\templates\README.md`
- `D:\UserData\Documents\云端服务器配置\docs\templates\project-template.md`
- `D:\UserData\Documents\云端服务器配置\docs\templates\server-record-template.md`
- `D:\UserData\Documents\云端服务器配置\docs\templates\incident-template.md`
- `D:\UserData\Documents\云端服务器配置\site\index.md`
- `D:\UserData\Documents\云端服务器配置\site\_config.yml`
- `D:\UserData\Documents\云端服务器配置\site\_layouts\default.html`
- `D:\UserData\Documents\云端服务器配置\site\assets\styles.css`
- `D:\UserData\Documents\云端服务器配置\.github\workflows\pages.yml`

### Modify

- `D:\UserData\Documents\云端服务器配置\.gitignore`
- `D:\UserData\Documents\云端服务器配置\README.md`
- `D:\UserData\Documents\云端服务器配置\README-feishu-codex.md`
- `D:\UserData\Documents\云端服务器配置\CHANGELOG.md`
- `D:\UserData\Documents\云端服务器配置\TODO.md`

### Validation Targets

- `git diff --check`
- `rg --files docs site .github`
- `Get-ChildItem -Recurse docs,site,.github`
- `Select-String` checks for required headings and links

## Task 1: Prepare Vault-Safe Repo Structure

**Files:**
- Modify: `D:\UserData\Documents\云端服务器配置\.gitignore`
- Create: `D:\UserData\Documents\云端服务器配置\docs\server\README.md`
- Create: `D:\UserData\Documents\云端服务器配置\docs\mobile\README.md`
- Create: `D:\UserData\Documents\云端服务器配置\docs\projects\README.md`
- Create: `D:\UserData\Documents\云端服务器配置\docs\runbooks\README.md`
- Create: `D:\UserData\Documents\云端服务器配置\docs\templates\README.md`

- [ ] **Step 1: Run a failing structure preflight**

```powershell
$targets = @(
  'docs/server/README.md',
  'docs/mobile/README.md',
  'docs/projects/README.md',
  'docs/runbooks/README.md',
  'docs/templates/README.md'
)
$targets | ForEach-Object {
  "{0}: {1}" -f $_, (Test-Path $_)
}
Select-String -Path '.gitignore' -Pattern '^\.(obsidian|trash)/$|^Thumbs\.db$|^\.DS_Store$'
```

Expected:

- Every `Test-Path` line prints `False`
- `Select-String` returns no matches because the Obsidian/local OS ignore rules are not present yet

- [ ] **Step 2: Update `.gitignore` with vault-safe ignore rules**

```gitignore
codex_pkg_check/
.obsidian/
.trash/
.DS_Store
Thumbs.db
```

- [ ] **Step 3: Create the five domain landing pages**

```diff
*** Begin Patch
*** Add File: docs/server/README.md
+# 服务器维护
+
+这里收服务器本身的资产信息、工具配置、服务状态和运维说明。
+
+## 入口
+
+- [服务器资产清单](inventory.md)
+- [Codex CLI 配置](codex-cli.md)
+- [Clash / 代理](clash-proxy.md)
+- [cc-connect / 飞书桥接](cc-connect.md)
+- [GitHub SSH](github-ssh.md)

*** Add File: docs/mobile/README.md
+# 移动端使用
+
+这里收手机端相关的使用方式，重点是飞书、ConnectBot 和移动工作流。
+
+## 入口
+
+- [飞书使用](feishu.md)
+- [ConnectBot 使用](connectbot.md)
+- [移动工作流](mobile-workflow.md)

*** Add File: docs/projects/README.md
+# 项目知识
+
+这里记录各个项目的定位、关系和维护边界。
+
+## 当前项目
+
+- [cloud-server-config](cloud-server-config.md)

*** Add File: docs/runbooks/README.md
+# 操作手册
+
+这里收可以直接照着执行的手册，适合初始化、排障和恢复场景。
+
+## 入口
+
+- [新服务器初始化](new-server-bootstrap.md)
+- [Codex 诊断](codex-diagnosis.md)
+- [代理排障](proxy-troubleshooting.md)
+- [飞书机器人排障](feishu-bot-troubleshooting.md)

*** Add File: docs/templates/README.md
+# 模板
+
+这里收可复用模板，避免以后重复从零起草。
+
+## 入口
+
+- [项目文档模板](project-template.md)
+- [服务器记录模板](server-record-template.md)
+- [故障复盘模板](incident-template.md)
*** End Patch
```

- [ ] **Step 4: Verify the skeleton is now present**

Run:

```powershell
$targets = @(
  'docs/server/README.md',
  'docs/mobile/README.md',
  'docs/projects/README.md',
  'docs/runbooks/README.md',
  'docs/templates/README.md'
)
$targets | ForEach-Object {
  "{0}: {1}" -f $_, (Test-Path $_)
}
Get-Content .gitignore
```

Expected:

- Every `Test-Path` line prints `True`
- `.gitignore` includes `.obsidian/`, `.trash/`, `.DS_Store`, `Thumbs.db`

- [ ] **Step 5: Commit the skeleton**

```bash
git add .gitignore docs/server/README.md docs/mobile/README.md docs/projects/README.md docs/runbooks/README.md docs/templates/README.md
git commit -m "docs: add knowledge base skeleton"
```

## Task 2: Rewrite the Root Entry and Align Existing Top-Level Docs

**Files:**
- Modify: `D:\UserData\Documents\云端服务器配置\README.md`
- Modify: `D:\UserData\Documents\云端服务器配置\README-feishu-codex.md`
- Modify: `D:\UserData\Documents\云端服务器配置\CHANGELOG.md`
- Modify: `D:\UserData\Documents\云端服务器配置\TODO.md`
- Create: `D:\UserData\Documents\云端服务器配置\docs\projects\cloud-server-config.md`

- [ ] **Step 1: Confirm the current root README still reflects only the toolkit view**

```powershell
Select-String -Path 'README.md' -Pattern '运维工具箱目录|docs/server/README.md|docs/mobile/README.md'
Select-String -Path 'TODO.md' -Pattern 'Create a dedicated GitHub repository|Add Git remote on server'
```

Expected:

- `README.md` matches `运维工具箱目录`
- `README.md` does not yet contain links to `docs/server/README.md` or `docs/mobile/README.md`
- `TODO.md` still contains already-finished bootstrap items

- [ ] **Step 2: Rewrite `README.md` as the knowledge base home**

```markdown
# 个人技术知识库 / 云端服务器配置

这个仓库现在同时承担两件事：

1. 保存当前云端服务器的远程脚本和运维资产
2. 作为我的第一版 Markdown 技术知识库主仓库

当前服务器上的对应路径是：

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

### 项目知识

- [项目总览](docs/projects/README.md)
- [cloud-server-config 项目说明](docs/projects/cloud-server-config.md)

### 操作手册

- [操作手册总览](docs/runbooks/README.md)
- [新服务器初始化](docs/runbooks/new-server-bootstrap.md)
- [Codex 诊断](docs/runbooks/codex-diagnosis.md)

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
4. 电脑端以 Obsidian 为主，手机端以查看和轻量补充为主
```

- [ ] **Step 3: Add structured navigation to `README-feishu-codex.md` and create the project page**

```diff
*** Begin Patch
*** Update File: README-feishu-codex.md
@@
 结合 OpenAI 官方 Codex 文档和 `cc-connect` 文档，可以把它理解成一句话：
 
 > OpenAI 的 Codex 是一个运行在本地终端里的 coding agent，能在选定目录里读代码、改代码、跑命令；`cc-connect` 则把这个本地 agent 挂到飞书里，让你可以直接在飞书对话框里远程使用它。
+
+## 0. 这份文档在知识库里的位置
+
+如果你只想快速定位移动端相关内容，先看下面几页：
+
+- [移动端总览](docs/mobile/README.md)
+- [飞书使用](docs/mobile/feishu.md)
+- [ConnectBot 使用](docs/mobile/connectbot.md)
+- [移动工作流](docs/mobile/mobile-workflow.md)
+
+这份 `README-feishu-codex.md` 继续保留为长文版手册，适合完整阅读。
*** Add File: docs/projects/cloud-server-config.md
+# cloud-server-config
+
+## 项目定位
+
+`cloud-server-config` 是当前这套云端服务器运维与知识沉淀仓库。
+
+它不是业务代码仓库，而是下面三类内容的组合：
+
+1. 远程安装、修复、校验脚本
+2. 服务器维护知识库
+3. 手机端远程使用说明
+
+## 当前包含的重点能力
+
+- 服务器端 Codex CLI 安装与配置
+- Clash / 代理控制
+- cc-connect 与飞书桥接
+- GitHub SSH 自检
+- 移动端使用和排障文档
+
+## 与其他仓库的关系
+
+- 工作型代码仓库：`/root/my-codex-project-sync`
+- 当前仓库：`/root/cloud-server-config`
+
+前者承载业务项目，后者承载环境、工具和知识库。
*** End Patch
```

- [ ] **Step 4: Update `CHANGELOG.md` and `TODO.md` so they reflect the knowledge-base phase**

```diff
*** Begin Patch
*** Update File: CHANGELOG.md
@@
 ## 2026-05-24
 
 ### Added
 
 - Initial server config toolkit directory at `/root/cloud-server-config`
 - Top-level `README.md` as the toolkit index
 - `README-feishu-codex.md` as the mobile usage knowledge base
 - Remote helper scripts for:
   - Codex installation and repair
   - cc-connect setup and sync
   - Clash / proxy configuration
   - Git / SSH / GitHub checks
+- Knowledge-base V1 design spec under `docs/superpowers/specs/`
+- Domain documentation skeleton under `docs/`
@@
 ### Initialized
 
 - Git repository initialized in `/root/cloud-server-config`
 - Initial commit created:
   - `9e8aeb6 Initialize cloud server config toolkit`
*** Update File: TODO.md
@@
-# TODO
-
-## High Priority
-
-- Create a dedicated GitHub repository for `/root/cloud-server-config`
-- Add Git remote on server and push initial history
-- Decide whether default branch should remain `master` or be renamed to `main`
-
-## Medium Priority
-
-- Add common error troubleshooting section to `README-feishu-codex.md`
-- Add high-frequency Feishu prompt templates
-- Add backup/export guidance for important server config files
-- Document how to recover `cc-connect` if Feishu auth expires
-
-## Nice to Have
-
-- Add a one-command health check script for:
-  - Codex
-  - cc-connect
-  - Clash
-  - GitHub SSH
-- Add a quick start script index in `README.md`
-- Add a minimal server inventory file:
-  - host
-  - key services
-  - main paths
+# TODO
+
+## High Priority
+
+- Fill `docs/server/inventory.md` with a redacted but useful server profile
+- Add screenshots or terminal captures for the mobile workflow
+- Push the public `site/` landing page and verify GitHub Pages deployment
+
+## Medium Priority
+
+- Add high-frequency Feishu prompt templates
+- Add backup/export guidance for important server config files
+- Add a short recovery checklist for `cc-connect` auth expiry
+- Add a health-check index page that links Codex, Clash, Feishu, and GitHub checks
+
+## Nice to Have
+
+- Add a reusable command index page under `docs/runbooks/`
+- Add a project onboarding checklist template
+- Add a second public page for the knowledge-base architecture overview
*** End Patch
```

- [ ] **Step 5: Verify the root docs now point to the new structure**

Run:

```powershell
git diff --check
Select-String -Path 'README.md' -Pattern 'docs/server/README.md|docs/mobile/README.md|docs/runbooks/README.md'
Select-String -Path 'README-feishu-codex.md' -Pattern '这份文档在知识库里的位置|docs/mobile/mobile-workflow.md'
Select-String -Path 'TODO.md' -Pattern 'Fill `docs/server/inventory.md`|Push the public `site/` landing page'
```

Expected:

- `git diff --check` prints nothing
- `README.md` matches all three new navigation links
- `README-feishu-codex.md` matches the new section and one structured link
- `TODO.md` no longer contains the old repository bootstrap tasks

- [ ] **Step 6: Commit the entry-point rewrite**

```bash
git add README.md README-feishu-codex.md CHANGELOG.md TODO.md docs/projects/cloud-server-config.md
git commit -m "docs: turn root docs into knowledge base entry points"
```

## Task 3: Seed the Server and Mobile Knowledge Areas

**Files:**
- Create: `D:\UserData\Documents\云端服务器配置\docs\server\inventory.md`
- Create: `D:\UserData\Documents\云端服务器配置\docs\server\codex-cli.md`
- Create: `D:\UserData\Documents\云端服务器配置\docs\server\clash-proxy.md`
- Create: `D:\UserData\Documents\云端服务器配置\docs\server\cc-connect.md`
- Create: `D:\UserData\Documents\云端服务器配置\docs\server\github-ssh.md`
- Create: `D:\UserData\Documents\云端服务器配置\docs\mobile\feishu.md`
- Create: `D:\UserData\Documents\云端服务器配置\docs\mobile\connectbot.md`
- Create: `D:\UserData\Documents\云端服务器配置\docs\mobile\mobile-workflow.md`

- [ ] **Step 1: Verify these files do not exist yet**

```powershell
$targets = @(
  'docs/server/inventory.md',
  'docs/server/codex-cli.md',
  'docs/server/clash-proxy.md',
  'docs/server/cc-connect.md',
  'docs/server/github-ssh.md',
  'docs/mobile/feishu.md',
  'docs/mobile/connectbot.md',
  'docs/mobile/mobile-workflow.md'
)
$targets | ForEach-Object {
  "{0}: {1}" -f $_, (Test-Path $_)
}
```

Expected:

- Every line prints `False`

- [ ] **Step 2: Create the first batch of server docs**

```diff
*** Begin Patch
*** Add File: docs/server/inventory.md
+# 服务器资产清单
+
+## 定位
+
+当前主运维服务器用于承载 Codex CLI、Clash 代理、cc-connect 和项目工作目录。
+
+## 已知服务
+
+- `codex-cli`
+- `clash-meta`
+- `cc-connect`
+
+## 关键路径
+
+- Codex 配置：`/root/.codex/`
+- cc-connect 配置：`/root/.cc-connect/`
+- 当前知识库：`/root/cloud-server-config`
+- 当前业务仓库：`/root/my-codex-project-sync`
+
+## 记录规则
+
+1. 不在这里写密码、API key 或私钥
+2. 如果需要记录公网 IP，只写在私有笔记副本，不写入公开内容
+3. 服务或路径变化后同步更新本页

*** Add File: docs/server/codex-cli.md
+# Codex CLI 配置
+
+## 当前角色
+
+Codex CLI 是服务器上的主要 coding agent，负责读代码、改文件、执行命令。
+
+## 关键位置
+
+- 配置目录：`/root/.codex/`
+- 配置文件：`/root/.codex/config.toml`
+- 认证文件：`/root/.codex/auth.json`
+- 常用工作目录：`/root/my-codex-project-sync`
+
+## 常用命令
+
+```bash
+codex
+codex exec "pwd"
+codex exec "git status --short --branch"
+```
+
+## 维护原则
+
+1. Provider、model、reasoning 的重大变化要记录到 `CHANGELOG.md`
+2. 不把 key 写进文档
+3. 优先把稳定的操作方式沉淀到 `docs/runbooks/`

*** Add File: docs/server/clash-proxy.md
+# Clash / 代理
+
+## 当前职责
+
+Clash 为服务器提供外网代理能力，主要覆盖 API 请求和 GitHub 访问。
+
+## 关键对象
+
+- 服务名：`clash-meta`
+- 代理开关：`proxy-on`、`proxy-off`、`proxy-status`
+
+## 常用检查
+
+```bash
+systemctl status clash-meta
+proxy-status
+proxy-on
+proxy-off
+```
+
+## 记录原则
+
+1. 订阅地址不写入文档
+2. 公开文档只描述机制，不写敏感节点信息
+3. 代理异常优先写入 `docs/runbooks/proxy-troubleshooting.md`

*** Add File: docs/server/cc-connect.md
+# cc-connect / 飞书桥接
+
+## 当前职责
+
+`cc-connect` 负责把飞书消息桥接到服务器上的 Codex CLI。
+
+## 关键位置
+
+- 配置目录：`/root/.cc-connect/`
+- 配置文件：`/root/.cc-connect/config.toml`
+- 服务名：`cc-connect`
+
+## 常用命令
+
+```bash
+systemctl status cc-connect
+systemctl restart cc-connect
+journalctl -u cc-connect -f
+```
+
+## 当前约定
+
+- 飞书侧与终端侧使用相同的 Codex provider / model 组合
+- 工作目录默认指向 `/root/my-codex-project-sync`
+- 排障先看服务状态，再看日志，再看代理

*** Add File: docs/server/github-ssh.md
+# GitHub SSH
+
+## 当前职责
+
+服务器通过 SSH 与 GitHub 仓库交互，用于 clone、fetch、pull 和 push。
+
+## 常用检查
+
+```bash
+ssh -T git@github.com
+git remote -v
+git status --short --branch
+```
+
+## 判断标准
+
+1. `ssh -T git@github.com` 返回认证成功提示
+2. `git remote -v` 指向预期仓库
+3. 当前分支与远端分支关系清晰
+
+## 注意
+
+“GitHub 能通过 git/ssh 使用”和“Codex 平台级集成 GitHub”不是一回事，排障时要分开判断。
*** End Patch
```

- [ ] **Step 3: Create the first batch of mobile docs**

```diff
*** Begin Patch
*** Add File: docs/mobile/feishu.md
+# 飞书使用
+
+## 角色
+
+飞书是移动端的任务入口，不是 SSH 终端。
+
+## 推荐用法
+
+- 发自然语言任务
+- 用 `/new` 切任务上下文
+- 用 `/current` 看当前会话
+- 用 `/stop` 停止当前执行
+
+## 适合发的请求
+
+```text
+请先阅读当前仓库结构，先不要改代码。
+```
+
+```text
+请只读检查当前仓库的 GitHub 配置，不要修改内容。
+```
+
+## 不适合的方式
+
+不要在飞书里只发：
+
+```text
+codex
+```
+
+飞书里应该发任务，而不是 shell 命令入口词。

*** Add File: docs/mobile/connectbot.md
+# ConnectBot 使用
+
+## 角色
+
+ConnectBot 负责直接登录服务器，适合查服务状态、改环境、看日志。
+
+## 常用命令
+
+```bash
+systemctl status cc-connect
+systemctl status clash-meta
+journalctl -u cc-connect -n 100 --no-pager
+proxy-status
+cd /root/cloud-server-config
+```
+
+## 适用场景
+
+1. 飞书机器人没反应
+2. 代理疑似失效
+3. 需要直接进 Linux 做运维
+
+## 不适用场景
+
+如果只是给 Codex 下任务，优先用飞书，而不是在 ConnectBot 里反复手敲长自然语言。

*** Add File: docs/mobile/mobile-workflow.md
+# 移动工作流
+
+## 链路
+
+```text
+飞书
+  -> cc-connect
+  -> Codex CLI
+  -> Linux 工作目录 / GitHub / API
+```
+
+## 推荐流程
+
+1. 在飞书里发任务
+2. 需要看服务状态时切到 ConnectBot
+3. 需要长期沉淀的结论回写到 Markdown 知识库
+
+## 分工
+
+- 飞书：任务入口
+- ConnectBot：服务器运维入口
+- Obsidian：长期知识整理入口
+
+## 原则
+
+不要把飞书、SSH、知识库混成一个入口；每个工具只承担自己最擅长的那部分。
*** End Patch
```

- [ ] **Step 4: Validate the server/mobile area**

Run:

```powershell
git diff --check
rg --files docs/server docs/mobile
Select-String -Path 'docs/server/*.md' -Pattern '^# '
Select-String -Path 'docs/mobile/*.md' -Pattern '^# '
```

Expected:

- `git diff --check` prints nothing
- `rg --files` lists all eight new files plus the two section `README.md` files
- Every file has a top-level heading

- [ ] **Step 5: Commit the server/mobile seed docs**

```bash
git add docs/server docs/mobile
git commit -m "docs: seed server and mobile knowledge sections"
```

## Task 4: Seed Runbooks and Reusable Templates

**Files:**
- Create: `D:\UserData\Documents\云端服务器配置\docs\runbooks\new-server-bootstrap.md`
- Create: `D:\UserData\Documents\云端服务器配置\docs\runbooks\codex-diagnosis.md`
- Create: `D:\UserData\Documents\云端服务器配置\docs\runbooks\proxy-troubleshooting.md`
- Create: `D:\UserData\Documents\云端服务器配置\docs\runbooks\feishu-bot-troubleshooting.md`
- Create: `D:\UserData\Documents\云端服务器配置\docs\templates\project-template.md`
- Create: `D:\UserData\Documents\云端服务器配置\docs\templates\server-record-template.md`
- Create: `D:\UserData\Documents\云端服务器配置\docs\templates\incident-template.md`

- [ ] **Step 1: Confirm the runbook and template files are missing**

```powershell
$targets = @(
  'docs/runbooks/new-server-bootstrap.md',
  'docs/runbooks/codex-diagnosis.md',
  'docs/runbooks/proxy-troubleshooting.md',
  'docs/runbooks/feishu-bot-troubleshooting.md',
  'docs/templates/project-template.md',
  'docs/templates/server-record-template.md',
  'docs/templates/incident-template.md'
)
$targets | ForEach-Object {
  "{0}: {1}" -f $_, (Test-Path $_)
}
```

Expected:

- Every line prints `False`

- [ ] **Step 2: Create the runbooks**

```diff
*** Begin Patch
*** Add File: docs/runbooks/new-server-bootstrap.md
+# 新服务器初始化
+
+## 目标
+
+把一台新服务器整理到可以跑 Codex、代理、GitHub 和飞书桥接的状态。
+
+## 最小顺序
+
+1. 基础系统更新
+2. 安装 Codex CLI
+3. 配置 Codex provider
+4. 安装并验证 Clash
+5. 配置 GitHub SSH
+6. 安装并验证 cc-connect
+7. 克隆业务仓库并校验工作目录
+
+## 配套脚本
+
+- `remote_install_codex.sh`
+- `remote_configure_codex.sh`
+- `remote_configure_clash_and_proxy.sh`
+- `remote_server_sshkey.sh`
+- `remote_cc_setup.sh`

*** Add File: docs/runbooks/codex-diagnosis.md
+# Codex 诊断
+
+## 先看什么
+
+1. `codex` 是否可执行
+2. `/root/.codex/` 配置是否存在
+3. 当前工作目录是否正确
+4. 外网和代理是否可用
+
+## 常用命令
+
+```bash
+which codex
+codex exec "pwd"
+codex exec "git status --short --branch"
+```
+
+## 判断思路
+
+- 命令不存在：安装问题
+- 命令能跑但外网失败：优先查代理
+- 命令能跑但仓库不对：查工作目录

*** Add File: docs/runbooks/proxy-troubleshooting.md
+# 代理排障
+
+## 先看什么
+
+1. `clash-meta` 服务是否在运行
+2. 代理环境变量是否生效
+3. 目标域名是直连失败还是代理失败
+
+## 常用命令
+
+```bash
+systemctl status clash-meta
+proxy-status
+proxy-off
+proxy-on
+```
+
+## 排障顺序
+
+- 服务状态
+- 变量状态
+- 访问目标
+- 节点选择

*** Add File: docs/runbooks/feishu-bot-troubleshooting.md
+# 飞书机器人排障
+
+## 现象分流
+
+### 现象 1：飞书完全没回复
+
+先查：
+
+- `systemctl status cc-connect`
+- `journalctl -u cc-connect -n 100 --no-pager`
+
+### 现象 2：飞书能回，但任务卡住
+
+再查：
+
+- Codex 当前工作目录
+- 外网代理
+- GitHub 连通性
+
+### 现象 3：说 GitHub 没连接
+
+区分：
+
+1. git/ssh 没连上
+2. 还是只是没有平台级集成
*** End Patch
```

- [ ] **Step 3: Create the reusable templates**

```diff
*** Begin Patch
*** Add File: docs/templates/project-template.md
+# 项目名称
+
+## 定位
+
+一句话说明这个项目是做什么的。
+
+## 当前状态
+
+- 阶段：
+- 负责人：
+- 仓库：
+
+## 关键入口
+
+- 文档：
+- 代码：
+- 运行目录：
+
+## 常见操作
+
+- 启动：
+- 部署：
+- 验证：

*** Add File: docs/templates/server-record-template.md
+# 服务器记录
+
+## 基本信息
+
+- 名称：
+- 用途：
+- 系统：
+
+## 服务清单
+
+- 服务 1：
+- 服务 2：
+
+## 关键路径
+
+- 路径 1：
+- 路径 2：
+
+## 注意事项
+
+1. 不记录密码
+2. 不记录完整私钥
+3. 只记录可维护信息

*** Add File: docs/templates/incident-template.md
+# 故障复盘
+
+## 事件摘要
+
+- 时间：
+- 影响：
+- 发现方式：
+
+## 现象
+
+- 
+
+## 根因
+
+- 
+
+## 处理过程
+
+1. 
+2. 
+3. 
+
+## 后续动作
+
+- 
*** End Patch
```

- [ ] **Step 4: Validate the runbooks and templates**

Run:

```powershell
git diff --check
rg --files docs/runbooks docs/templates
Select-String -Path 'docs/runbooks/*.md' -Pattern '^# '
Select-String -Path 'docs/templates/*.md' -Pattern '^# '
```

Expected:

- `git diff --check` prints nothing
- `rg --files` lists the new runbooks and templates
- Every file has a top-level heading

- [ ] **Step 5: Commit the runbooks and templates**

```bash
git add docs/runbooks docs/templates
git commit -m "docs: add runbooks and reusable templates"
```

## Task 5: Add the Public Pages Landing Page and Deployment Workflow

**Files:**
- Create: `D:\UserData\Documents\云端服务器配置\site\index.md`
- Create: `D:\UserData\Documents\云端服务器配置\site\_config.yml`
- Create: `D:\UserData\Documents\云端服务器配置\site\_layouts\default.html`
- Create: `D:\UserData\Documents\云端服务器配置\site\assets\styles.css`
- Create: `D:\UserData\Documents\云端服务器配置\.github\workflows\pages.yml`

- [ ] **Step 1: Confirm the public site and workflow files are absent**

```powershell
$targets = @(
  'site/index.md',
  'site/_config.yml',
  'site/_layouts/default.html',
  'site/assets/styles.css',
  '.github/workflows/pages.yml'
)
$targets | ForEach-Object {
  "{0}: {1}" -f $_, (Test-Path $_)
}
```

Expected:

- Every line prints `False`

- [ ] **Step 2: Create the Pages source files**

```diff
*** Begin Patch
*** Add File: site/_config.yml
+title: 云端服务器配置知识库
+description: 公开导航页
+markdown: kramdown

*** Add File: site/_layouts/default.html
+<!doctype html>
+<html lang="zh-CN">
+  <head>
+    <meta charset="utf-8">
+    <meta name="viewport" content="width=device-width, initial-scale=1">
+    <title>{{ page.title | default: site.title }}</title>
+    <meta name="description" content="{{ page.description | default: site.description }}">
+    <link rel="stylesheet" href="{{ '/assets/styles.css' | relative_url }}">
+  </head>
+  <body>
+    <main class="page">
+      {{ content }}
+    </main>
+  </body>
+</html>

*** Add File: site/assets/styles.css
+:root {
+  color-scheme: light;
+  --bg: #f7f7fb;
+  --text: #171717;
+  --muted: #5b6270;
+  --panel: #ffffff;
+  --border: #d9deea;
+  --link: #1858d6;
+}
+
+* {
+  box-sizing: border-box;
+}
+
+body {
+  margin: 0;
+  background: var(--bg);
+  color: var(--text);
+  font: 16px/1.6 -apple-system, BlinkMacSystemFont, "Segoe UI", sans-serif;
+}
+
+.page {
+  max-width: 860px;
+  margin: 0 auto;
+  padding: 48px 20px 72px;
+}
+
+.panel {
+  background: var(--panel);
+  border: 1px solid var(--border);
+  border-radius: 8px;
+  padding: 20px;
+  margin: 18px 0;
+}
+
+h1, h2 {
+  margin-top: 0;
+}
+
+p, li {
+  color: var(--muted);
+}
+
+a {
+  color: var(--link);
+}

*** Add File: site/index.md
+---
+layout: default
+title: 云端服务器配置知识库
+description: 公开导航页
+---
+
+# 云端服务器配置知识库
+
+这是一个以 Markdown 为主的个人技术知识库项目。公开页面只提供导航和范围说明，不公开敏感配置。
+
+<section class="panel">
+
+## 这个项目做什么
+
+- 维护云端服务器配置知识
+- 维护移动端远程使用流程
+- 沉淀操作手册和模板
+
+</section>
+
+<section class="panel">
+
+## 当前结构
+
+- `docs/server/`：服务器维护
+- `docs/mobile/`：手机 / 飞书使用
+- `docs/projects/`：项目知识
+- `docs/runbooks/`：操作手册
+- `docs/templates/`：模板
+
+</section>
+
+<section class="panel">
+
+## 公开边界
+
+这个页面不会展示：
+
+- 密钥
+- 代理订阅
+- 真实登录凭据
+- 内部排障细节
+
+</section>
*** End Patch
```

- [ ] **Step 3: Add a GitHub Pages workflow that builds from `site/`**

GitHub Docs currently say a branch source can publish from repository root or `/docs`, and a custom GitHub Actions workflow is the supported way to publish from another directory. This workflow keeps the approved `site/` layout and uses the Jekyll Pages build action to transform `site/index.md` into a deployable site artifact.

```yaml
name: Deploy GitHub Pages

on:
  push:
    branches:
      - main
      - master
    paths:
      - "site/**"
      - ".github/workflows/pages.yml"
  workflow_dispatch:

permissions:
  contents: read
  pages: write
  id-token: write

concurrency:
  group: github-pages
  cancel-in-progress: true

jobs:
  build:
    runs-on: ubuntu-latest
    steps:
      - name: Checkout
        uses: actions/checkout@v4

      - name: Configure GitHub Pages
        id: pages
        uses: actions/configure-pages@v5

      - name: Build with Jekyll
        uses: actions/jekyll-build-pages@v1
        with:
          source: ./site
          destination: ./_site

      - name: Upload Pages artifact
        uses: actions/upload-pages-artifact@v4

  deploy:
    environment:
      name: github-pages
      url: ${{ steps.deployment.outputs.page_url }}
    runs-on: ubuntu-latest
    needs: build
    steps:
      - name: Deploy to GitHub Pages
        id: deployment
        uses: actions/deploy-pages@v4
```

- [ ] **Step 4: Validate the site/workflow structure**

Run:

```powershell
git diff --check
Get-ChildItem -Recurse site,.github | Select-Object FullName
Select-String -Path '.github/workflows/pages.yml' -Pattern 'actions/jekyll-build-pages@v1|actions/deploy-pages@v4'
Select-String -Path 'site/index.md' -Pattern '^layout: default$|^# 云端服务器配置知识库$'
```

Expected:

- `git diff --check` prints nothing
- `Get-ChildItem` shows the site files and workflow file
- The workflow contains both `actions/jekyll-build-pages@v1` and `actions/deploy-pages@v4`
- `site/index.md` contains both the layout line and the page title

- [ ] **Step 5: Commit the public site scaffold**

```bash
git add site .github/workflows/pages.yml
git commit -m "docs: add public pages landing page"
```

## Task 6: Final Repository Sweep

**Files:**
- Modify: any files touched in Tasks 1-5 if the sweep finds broken links, duplicated wording, or missing navigation

- [ ] **Step 1: Run a final file inventory**

```powershell
rg --files docs site .github
Get-ChildItem -Recurse docs,site,.github | Select-Object FullName
```

Expected:

- All planned files are present
- The file tree matches the approved V1 structure

- [ ] **Step 2: Run a final content sanity pass**

```powershell
Select-String -Path 'README.md' -Pattern 'docs/server/README.md|README-feishu-codex.md|docs/runbooks/README.md'
Select-String -Path 'docs/server/README.md' -Pattern 'inventory.md|codex-cli.md|clash-proxy.md'
Select-String -Path 'docs/mobile/README.md' -Pattern 'feishu.md|connectbot.md|mobile-workflow.md'
Select-String -Path 'docs/runbooks/README.md' -Pattern 'new-server-bootstrap.md|codex-diagnosis.md'
Select-String -Path 'docs/templates/README.md' -Pattern 'project-template.md|server-record-template.md|incident-template.md'
git diff --check
```

Expected:

- Every `Select-String` command returns matches
- `git diff --check` prints nothing

- [ ] **Step 3: Review git status and commit the sweep only if edits were needed**

Run:

```bash
git status --short
```

Expected:

- If no sweep edits were needed, there is nothing new to commit
- If there are last-minute doc fixes, stage only those fixes and commit them with:

```bash
git add README.md README-feishu-codex.md docs site .github
git commit -m "docs: polish knowledge base v1 structure"
```

## Self-Review Checklist

- The plan covers every approved area from the design: `docs/server`, `docs/mobile`, `docs/projects`, `docs/runbooks`, `docs/templates`, and `site/`
- No task depends on an unspecified toolchain beyond Git, PowerShell, and standard GitHub Actions
- The `site/` deployment path matches current GitHub Pages guidance by using a custom workflow instead of assuming GitHub can publish directly from `site/`
- No step instructs the engineer to add secrets, passwords, API keys, or private IP details to Markdown files
