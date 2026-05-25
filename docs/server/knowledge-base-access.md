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
