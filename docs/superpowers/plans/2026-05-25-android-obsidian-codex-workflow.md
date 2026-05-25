# Android Obsidian Codex Workflow Implementation Plan

> **For agentic workers:** REQUIRED SUB-SKILL: Use superpowers:subagent-driven-development (recommended) or superpowers:executing-plans to implement this plan task-by-task. Steps use checkbox (`- [ ]`) syntax for tracking.

**Goal:** 为安卓小米手机建立一条稳定的 `Obsidian -> 电脑 Git -> GitHub -> 服务器 Codex` 协同链路，并把它沉淀成仓库内文档与一份电脑端同步脚本。

**Architecture:** 本次只落地“方案 A”：手机端负责写作和轻编辑，电脑端负责 Git 提交与推送，服务器端负责 `git pull` 后供 Codex 读取。实现上以文档优先，先把信息架构、操作手册和设备设置说明补齐，再增加一个只同步知识库内容的 PowerShell 脚本，避免误把根目录其他未跟踪脚本一起提交。

**Tech Stack:** Markdown, Obsidian, Android (Xiaomi/HyperOS), PowerShell, Git, GitHub, SSH, Bash

---

## File Map

### Create

- `D:\UserData\Documents\云端服务器配置\docs\mobile\obsidian-android.md`
- `D:\UserData\Documents\云端服务器配置\docs\runbooks\knowledge-base-sync.md`
- `D:\UserData\Documents\云端服务器配置\docs\server\knowledge-base-access.md`
- `D:\UserData\Documents\云端服务器配置\sync-knowledge-base.ps1`

### Modify

- `D:\UserData\Documents\云端服务器配置\README.md`
- `D:\UserData\Documents\云端服务器配置\docs\mobile\README.md`
- `D:\UserData\Documents\云端服务器配置\docs\mobile\mobile-workflow.md`
- `D:\UserData\Documents\云端服务器配置\docs\runbooks\README.md`
- `D:\UserData\Documents\云端服务器配置\docs\server\README.md`
- `D:\UserData\Documents\云端服务器配置\docs\projects\cloud-server-config.md`

### Validation Targets

- `git diff --check`
- `powershell -NoProfile -ExecutionPolicy Bypass -File .\sync-knowledge-base.ps1 -WhatIf -Message "docs: smoke test"`
- `Select-String` checks for `Obsidian` / `Xiaomi` / `/root/cloud-server-config`
- `rg --files docs README.md *.ps1`

## Task 1: Add the Android/Xiaomi Obsidian Workflow Docs

**Files:**
- Create: `D:\UserData\Documents\云端服务器配置\docs\mobile\obsidian-android.md`
- Create: `D:\UserData\Documents\云端服务器配置\docs\runbooks\knowledge-base-sync.md`
- Modify: `D:\UserData\Documents\云端服务器配置\README.md`
- Modify: `D:\UserData\Documents\云端服务器配置\docs\mobile\README.md`
- Modify: `D:\UserData\Documents\云端服务器配置\docs\mobile\mobile-workflow.md`
- Modify: `D:\UserData\Documents\云端服务器配置\docs\runbooks\README.md`

- [ ] **Step 1: Run a preflight to confirm the new docs do not exist yet**

```powershell
$targets = @(
  'docs/mobile/obsidian-android.md',
  'docs/runbooks/knowledge-base-sync.md'
)
$targets | ForEach-Object {
  '{0}: {1}' -f $_, (Test-Path $_)
}
Select-String -Path 'docs/mobile/README.md','docs/mobile/mobile-workflow.md','docs/runbooks/README.md','README.md' -Pattern 'obsidian-android|knowledge-base-sync'
```

Expected:

- Both `Test-Path` lines print `False`
- `Select-String` returns no matches for the new file names

- [ ] **Step 2: Create `docs/mobile/obsidian-android.md` with the Android/Xiaomi operating contract**

```markdown
# 安卓 Obsidian 使用

## 适用范围

这份说明面向安卓手机，当前默认机型是小米 / HyperOS。

本仓库当前推荐的移动写作方式是：

```text
手机 Obsidian 写内容
  -> 电脑端 Git 提交和推送
  -> GitHub
  -> 服务器 git pull
  -> 服务器 Codex 读取仓库内容
```

## 当前推荐方案

优先使用“手机写作，电脑管 Git”的方式，不把手机当作主 Git 终端。

### 手机负责

- 新建笔记
- 补充知识
- 改小段落
- 查看现有文档

### 电脑负责

- 调整目录
- 批量改文档
- `git add / commit / push`
- 处理冲突

### 服务器负责

- `git pull`
- 让 Codex 读取最新仓库内容

## 小米 / HyperOS 需要额外检查的设置

1. 给 `Obsidian` 开启文件存储权限
2. 给 `Obsidian` 关闭省电限制，设为“无限制”或等价选项
3. 如果后续使用同步工具，给同步工具开启自启动
4. 不要长时间在手机和电脑上同时编辑同一篇笔记

## Vault 建议

建议直接把本仓库作为一个 Obsidian vault 使用，而不是再拆一个移动端专用库。

## 当前不推荐的做法

现阶段不把安卓端直推 GitHub 作为默认方案，也不把手机当成服务器运维主入口。

安卓直推 GitHub 只作为后续进阶方案，等当前主链路稳定后再考虑。
```

- [ ] **Step 3: Create `docs/runbooks/knowledge-base-sync.md` with the end-to-end operating steps**

```markdown
# 知识库同步手册

## 目标

把手机、电脑、GitHub、服务器 Codex 的职责拆开，形成一条稳定同步链路。

## 标准链路

```text
安卓 Obsidian
  -> 电脑仓库
  -> Git commit / push
  -> GitHub
  -> 服务器 /root/cloud-server-config git pull
  -> 服务器 Codex 读取
```

## 日常流程

### 场景 1：手机上补了一篇笔记

1. 在手机 Obsidian 保存内容
2. 回到电脑打开同一个仓库
3. 检查差异
4. 运行 `sync-knowledge-base.ps1`
5. 在服务器仓库执行 `git pull`
6. 再让服务器上的 Codex 读取或使用这篇文档

### 场景 2：电脑上做结构性整理

1. 在电脑端调整目录或批量修改文档
2. 本地提交并推送
3. 服务器执行 `git pull`

### 场景 3：服务器 Codex 需要最新知识

1. 先确认 GitHub 上已经有最新提交
2. 登录服务器进入 `/root/cloud-server-config`
3. 执行 `git pull --ff-only`
4. 再在该目录下使用 Codex

## 原则

- 手机写作，不做主同步
- 电脑提交，不混入无关脚本
- 服务器只读仓库事实，不读取手机本地状态
```

- [ ] **Step 4: Update the existing entry docs so the new workflow is discoverable**

```diff
*** Begin Patch
*** Update File: README.md
@@
 ### 手机 / 飞书使用
 
 - [移动端总览](docs/mobile/README.md)
 - [飞书 + Codex 长文手册](README-feishu-codex.md)
 - [移动工作流](docs/mobile/mobile-workflow.md)
 +- [安卓 Obsidian 使用](docs/mobile/obsidian-android.md)
 @@
 ### 操作手册
 
 - [操作手册总览](docs/runbooks/README.md)
 - [新服务器初始化](docs/runbooks/new-server-bootstrap.md)
 - [Codex 诊断](docs/runbooks/codex-diagnosis.md)
 +- [知识库同步手册](docs/runbooks/knowledge-base-sync.md)

*** Update File: docs/mobile/README.md
@@
 ## 入口
 
 - [飞书使用](feishu.md)
 - [ConnectBot 使用](connectbot.md)
 - [移动工作流](mobile-workflow.md)
 +- [安卓 Obsidian 使用](obsidian-android.md)

*** Update File: docs/mobile/mobile-workflow.md
@@
 ## 链路
 
 ```text
 飞书
   -> cc-connect
   -> Codex CLI
   -> Linux 工作目录 / GitHub / API
 ```
+
+## 知识沉淀链路
+
+```text
+安卓 Obsidian
+  -> 电脑 Git
+  -> GitHub
+  -> 服务器 /root/cloud-server-config
+  -> 服务器 Codex
+```
@@
 ## 分工
 
 - 飞书：任务入口
 - ConnectBot：服务器运维入口
 - Obsidian：长期知识整理入口
 +- 电脑 Git：知识库提交与推送入口

*** Update File: docs/runbooks/README.md
@@
 ## 入口
 
 - [新服务器初始化](new-server-bootstrap.md)
 - [Codex 诊断](codex-diagnosis.md)
 - [代理排障](proxy-troubleshooting.md)
 - [飞书机器人排障](feishu-bot-troubleshooting.md)
 +- [知识库同步手册](knowledge-base-sync.md)
*** End Patch
```

- [ ] **Step 5: Verify the docs are linked and searchable**

Run:

```powershell
Select-String -Path 'README.md','docs/mobile/README.md','docs/mobile/mobile-workflow.md','docs/runbooks/README.md' -Pattern 'obsidian-android|knowledge-base-sync'
Select-String -Path 'docs/mobile/obsidian-android.md','docs/runbooks/knowledge-base-sync.md' -Pattern 'Xiaomi|HyperOS|/root/cloud-server-config|git pull --ff-only'
```

Expected:

- The first command shows every new link at least once
- The second command confirms Android/Xiaomi guidance and the server pull path are documented

- [ ] **Step 6: Commit the workflow docs**

```bash
git add README.md docs/mobile/README.md docs/mobile/mobile-workflow.md docs/mobile/obsidian-android.md docs/runbooks/README.md docs/runbooks/knowledge-base-sync.md
git commit -m "docs: add android obsidian workflow"
```

## Task 2: Add a Narrow Desktop Sync Script for Knowledge Base Updates

**Files:**
- Create: `D:\UserData\Documents\云端服务器配置\sync-knowledge-base.ps1`
- Modify: `D:\UserData\Documents\云端服务器配置\docs\runbooks\knowledge-base-sync.md`

- [ ] **Step 1: Confirm the helper script does not exist yet**

```powershell
Test-Path '.\sync-knowledge-base.ps1'
```

Expected:

- The command prints `False`

- [ ] **Step 2: Create `sync-knowledge-base.ps1` so only knowledge-base files are staged**

```powershell
param(
    [Parameter(Mandatory = $true)]
    [string]$Message,

    [switch]$Push,
    [switch]$WhatIf
)

$ErrorActionPreference = 'Stop'

$repoRoot = Split-Path -Parent $MyInvocation.MyCommand.Path
Set-Location $repoRoot

$targets = @(
    'README.md',
    'README-feishu-codex.md',
    'CHANGELOG.md',
    'TODO.md',
    'docs',
    'site',
    '.github'
)

Write-Host "Repository: $repoRoot"
Write-Host 'Targets:'
$targets | ForEach-Object { Write-Host "  - $_" }

if ($WhatIf) {
    Write-Host 'WhatIf mode enabled. No git commands will modify history.'
    git status --short -- README.md README-feishu-codex.md CHANGELOG.md TODO.md docs site .github
    return
}

git add -- @targets
$staged = git diff --cached --name-only

if (-not $staged) {
    Write-Host 'No staged knowledge-base changes found.'
    return
}

git commit -m $Message

if ($Push) {
    $branch = git branch --show-current
    git push origin $branch
}
```

- [ ] **Step 3: Update the runbook to use the new script**

```diff
*** Begin Patch
*** Update File: docs/runbooks/knowledge-base-sync.md
@@
 ### 场景 1：手机上补了一篇笔记
 
 1. 在手机 Obsidian 保存内容
 2. 回到电脑打开同一个仓库
 3. 检查差异
 -4. 运行 `sync-knowledge-base.ps1`
 +4. 运行 `powershell -NoProfile -ExecutionPolicy Bypass -File .\\sync-knowledge-base.ps1 -Message "docs: update notes" -Push`
 5. 在服务器仓库执行 `git pull`
 6. 再让服务器上的 Codex 读取或使用这篇文档
*** End Patch
```

- [ ] **Step 4: Smoke-test the helper in dry-run mode**

Run:

```powershell
powershell -NoProfile -ExecutionPolicy Bypass -File .\sync-knowledge-base.ps1 -WhatIf -Message "docs: smoke test"
```

Expected:

- The script prints the repository path and target list
- No commit is created
- No push occurs

- [ ] **Step 5: Commit the helper script**

```bash
git add sync-knowledge-base.ps1 docs/runbooks/knowledge-base-sync.md
git commit -m "tools: add knowledge base sync helper"
```

## Task 3: Document What the Server Codex Can Read

**Files:**
- Create: `D:\UserData\Documents\云端服务器配置\docs\server\knowledge-base-access.md`
- Modify: `D:\UserData\Documents\云端服务器配置\docs\server\README.md`
- Modify: `D:\UserData\Documents\云端服务器配置\docs\projects\cloud-server-config.md`

- [ ] **Step 1: Confirm the server-side knowledge doc is missing**

```powershell
Test-Path 'docs/server/knowledge-base-access.md'
Select-String -Path 'docs/server/README.md','docs/projects/cloud-server-config.md' -Pattern 'knowledge-base-access|/root/cloud-server-config'
```

Expected:

- `Test-Path` prints `False`
- The search does not show `knowledge-base-access.md`

- [ ] **Step 2: Create `docs/server/knowledge-base-access.md`**

```markdown
# 服务器 Codex 如何读取知识库

## 当前读取位置

服务器上的知识库仓库路径是：

```text
/root/cloud-server-config
```

## 服务器 Codex 能读到什么

Codex 只能读取服务器当前工作目录里的实际文件内容。

这意味着：

- 手机上刚写但还没同步到电脑和 GitHub 的内容，服务器读不到
- GitHub 上有了新提交，但服务器还没 `git pull`，服务器也读不到
- 只有当 `/root/cloud-server-config` 已经更新后，服务器 Codex 才能读到最新知识

## 标准更新动作

```bash
cd /root/cloud-server-config
git pull --ff-only
```

## 使用建议

1. 需要让服务器 Codex 参考最新知识时，先确认 GitHub 上已有最新提交
2. 再在服务器仓库执行 `git pull --ff-only`
3. 然后再从飞书、ConnectBot 或服务器终端里使用 Codex
```

- [ ] **Step 3: Link the new server doc from the existing indexes**

```diff
*** Begin Patch
*** Update File: docs/server/README.md
@@
 ## 入口
 
 - [服务器资产清单](inventory.md)
 - [Codex CLI 配置](codex-cli.md)
 - [Clash / 代理](clash-proxy.md)
 - [cc-connect / 飞书桥接](cc-connect.md)
 - [GitHub SSH](github-ssh.md)
 +- [服务器 Codex 如何读取知识库](knowledge-base-access.md)

*** Update File: docs/projects/cloud-server-config.md
@@
 ## 当前包含的重点能力
 
 - 服务器端 Codex CLI 安装与配置
 - Clash / 代理控制
 - cc-connect 与飞书桥接
 - GitHub SSH 自检
 - 移动端使用和排障文档
 +- 服务器如何读取并更新知识库仓库
@@
 前者承载业务项目，后者承载环境、工具和知识库。
+
+与知识库读取相关的服务器路径固定为：
+
+```text
+/root/cloud-server-config
+```
*** End Patch
```

- [ ] **Step 4: Verify the server-reading contract is explicit**

Run:

```powershell
Select-String -Path 'docs/server/knowledge-base-access.md','docs/server/README.md','docs/projects/cloud-server-config.md' -Pattern '/root/cloud-server-config|git pull --ff-only|读到'
```

Expected:

- The output includes the server path and `git pull --ff-only`
- The index pages now link to `knowledge-base-access.md`

- [ ] **Step 5: Commit the server-reading docs**

```bash
git add docs/server/knowledge-base-access.md docs/server/README.md docs/projects/cloud-server-config.md
git commit -m "docs: explain server knowledge base access"
```

## Task 4: Final Verification and Operator Acceptance

**Files:**
- Validate: `D:\UserData\Documents\云端服务器配置\README.md`
- Validate: `D:\UserData\Documents\云端服务器配置\docs\mobile\obsidian-android.md`
- Validate: `D:\UserData\Documents\云端服务器配置\docs\runbooks\knowledge-base-sync.md`
- Validate: `D:\UserData\Documents\云端服务器配置\docs\server\knowledge-base-access.md`
- Validate: `D:\UserData\Documents\云端服务器配置\sync-knowledge-base.ps1`

- [ ] **Step 1: Run final text and whitespace validation**

Run:

```powershell
git diff --check
rg -n "TBD|implement later|appropriate error handling|Similar to Task" docs/mobile docs/runbooks docs/server README.md sync-knowledge-base.ps1
```

Expected:

- `git diff --check` prints nothing
- `rg` returns no placeholder language

- [ ] **Step 2: Re-run the helper smoke test**

Run:

```powershell
powershell -NoProfile -ExecutionPolicy Bypass -File .\sync-knowledge-base.ps1 -WhatIf -Message "docs: final smoke test"
```

Expected:

- The helper still prints targets without modifying history

- [ ] **Step 3: Verify the repository navigation**

Run:

```powershell
Select-String -Path 'README.md','docs/mobile/README.md','docs/runbooks/README.md','docs/server/README.md' -Pattern 'obsidian-android|knowledge-base-sync|knowledge-base-access'
```

Expected:

- The root and section indexes all point to the new docs

- [ ] **Step 4: Commit the final polish**

```bash
git add README.md docs/mobile/README.md docs/mobile/mobile-workflow.md docs/mobile/obsidian-android.md docs/runbooks/README.md docs/runbooks/knowledge-base-sync.md docs/server/README.md docs/server/knowledge-base-access.md docs/projects/cloud-server-config.md sync-knowledge-base.ps1
git commit -m "docs: finalize android knowledge workflow"
```

- [ ] **Step 5: Push the branch for review**

```bash
git push origin codex/knowledge-base-v1
```
