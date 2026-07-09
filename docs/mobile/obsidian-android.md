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

## 当前推荐的免费同步路线

如果不购买 Obsidian Sync，当前推荐路线是：

- 手机和电脑之间：Syncthing
- 电脑到 GitHub：Git
- 服务器读取：`git pull --ff-only`

详细步骤见：

- [安卓 + Windows 免费同步方案](obsidian-syncthing-setup.md)
