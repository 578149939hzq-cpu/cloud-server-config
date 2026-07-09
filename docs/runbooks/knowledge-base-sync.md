# 知识库同步手册

## 目标

把手机和电脑的 Obsidian vault 同步职责拆开，形成一条不依赖服务器的稳定本机同步链路。

## 标准链路

```text
电脑 Obsidian
  <-> Syncthing
  <-> 安卓 Obsidian

电脑 Git -> GitHub 只是可选备份
```

## 日常流程

### 场景 1：手机上补了一篇笔记

1. 在手机 Obsidian 保存内容
2. 打开 Syncthing，让它同步回电脑
3. 回到电脑打开同一个 vault，确认内容已经出现
4. 如果需要备份，再运行 `powershell -NoProfile -ExecutionPolicy Bypass -File .\sync-knowledge-base.ps1 -Message "docs: update notes" -Push`

### 场景 2：电脑上做结构性整理

1. 在电脑端调整目录或批量修改文档
2. 等 Syncthing 同步到手机
3. 如果需要备份，再本地提交并推送到 GitHub

### 场景 3：只想电脑和手机保持一致

1. 确保电脑和手机都在 Syncthing 里是 `Up to Date`
2. 手机 Obsidian 打开的是 Syncthing 同步下来的同一个文件夹
3. 电脑 Obsidian 打开的是电脑本地同一个 vault 根目录

### 场景 4：GitHub 备份

1. 先确认 Syncthing 已经把手机内容同步回电脑
2. 在电脑端检查差异
3. 运行同步脚本提交并推送

## 原则

- Syncthing 负责电脑和手机之间的真实文件同步
- 手机适合查看、轻编辑、临时记录
- 电脑适合整理结构、处理冲突、做 GitHub 备份
- 服务器已停用，不再作为当前同步链路的一部分
