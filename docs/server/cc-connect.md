# cc-connect / 飞书桥接

## 当前职责

`cc-connect` 负责把飞书消息桥接到服务器上的 Codex CLI。

## 关键位置

- 配置目录：`/root/.cc-connect/`
- 配置文件：`/root/.cc-connect/config.toml`
- 服务名：`cc-connect`

## 常用命令

```bash
systemctl status cc-connect
systemctl restart cc-connect
journalctl -u cc-connect -f
```

## 当前约定

- 飞书侧与终端侧使用相同的 Codex provider / model 组合
- 工作目录默认指向 `/root/my-codex-project-sync`
- 排障先看服务状态，再看日志，再看代理
