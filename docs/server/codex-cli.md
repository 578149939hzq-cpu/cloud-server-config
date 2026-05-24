# Codex CLI 配置

## 当前角色

Codex CLI 是服务器上的主要 coding agent，负责读代码、改文件、执行命令。

## 关键位置

- 配置目录：`/root/.codex/`
- 配置文件：`/root/.codex/config.toml`
- 认证文件：`/root/.codex/auth.json`
- 常用工作目录：`/root/my-codex-project-sync`

## 常用命令

```bash
codex
codex exec "pwd"
codex exec "git status --short --branch"
```

## 维护原则

1. Provider、model、reasoning 的重大变化要记录到 `CHANGELOG.md`
2. 不把 key 写进文档
3. 优先把稳定的操作方式沉淀到 `docs/runbooks/`
