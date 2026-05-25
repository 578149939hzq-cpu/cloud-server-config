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
4. 运行 `powershell -NoProfile -ExecutionPolicy Bypass -File .\sync-knowledge-base.ps1 -Message "docs: update notes" -Push`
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
