# cloud-server-config

## 项目定位

`cloud-server-config` 是当前这套云端服务器运维与知识沉淀仓库。

它不是业务代码仓库，而是下面三类内容的组合：

1. 远程安装、修复、校验脚本
2. 服务器维护知识库
3. 手机端远程使用说明

## 当前包含的重点能力

- 服务器端 Codex CLI 安装与配置
- Clash / 代理控制
- cc-connect 与飞书桥接
- GitHub SSH 自检
- 移动端使用和排障文档
- 服务器如何读取并更新知识库仓库

## 与其他仓库的关系

- 工作型代码仓库：`/root/my-codex-project-sync`
- 当前仓库：`/root/cloud-server-config`

前者承载业务项目，后者承载环境、工具和知识库。

与知识库读取相关的服务器路径固定为：

```text
/root/cloud-server-config
```
