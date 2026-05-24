# 代理排障

## 先看什么

1. `clash-meta` 服务是否在运行
2. 代理环境变量是否生效
3. 目标域名是直连失败还是代理失败

## 常用命令

```bash
systemctl status clash-meta
proxy-status
proxy-off
proxy-on
```

## 排障顺序

- 服务状态
- 变量状态
- 访问目标
- 节点选择
