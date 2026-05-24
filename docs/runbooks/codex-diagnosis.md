# Codex 诊断

## 先看什么

1. `codex` 是否可执行
2. `/root/.codex/` 配置是否存在
3. 当前工作目录是否正确
4. 外网和代理是否可用

## 常用命令

```bash
which codex
codex exec "pwd"
codex exec "git status --short --branch"
```

## 判断思路

- 命令不存在：安装问题
- 命令能跑但外网失败：优先查代理
- 命令能跑但仓库不对：查工作目录
