# 飞书机器人排障

## 现象分流

### 现象 1：飞书完全没回复

先查：

- `systemctl status cc-connect`
- `journalctl -u cc-connect -n 100 --no-pager`

### 现象 2：飞书能回，但任务卡住

再查：

- Codex 当前工作目录
- 外网代理
- GitHub 连通性

### 现象 3：说 GitHub 没连接

区分：

1. git/ssh 没连上
2. 还是只是没有平台级集成
