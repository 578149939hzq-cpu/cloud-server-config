# Clash / 代理

## 当前职责

Clash 为服务器提供外网代理能力，主要覆盖 API 请求和 GitHub 访问。

## 关键对象

- 服务名：`clash-meta`
- 代理开关：`proxy-on`、`proxy-off`、`proxy-status`

## 常用检查

```bash
systemctl status clash-meta
proxy-status
proxy-on
proxy-off
```

## 记录原则

1. 订阅地址不写入文档
2. 公开文档只描述机制，不写敏感节点信息
3. 代理异常优先写入 `docs/runbooks/proxy-troubleshooting.md`
