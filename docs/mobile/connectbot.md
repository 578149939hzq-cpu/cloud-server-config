# ConnectBot 使用

## 角色

ConnectBot 负责直接登录服务器，适合查服务状态、改环境、看日志。

## 常用命令

```bash
systemctl status cc-connect
systemctl status clash-meta
journalctl -u cc-connect -n 100 --no-pager
proxy-status
cd /root/cloud-server-config
```

## 适用场景

1. 飞书机器人没反应
2. 代理疑似失效
3. 需要直接进 Linux 做运维

## 不适用场景

如果只是给 Codex 下任务，优先用飞书，而不是在 ConnectBot 里反复手敲长自然语言。
