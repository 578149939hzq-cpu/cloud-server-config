# 个人知识库 V1 设计文档

## 1. 背景

当前仓库 `D:\UserData\Documents\云端服务器配置` 已经承载了云端 Linux 服务器的安装脚本、Codex 配置、Clash 代理配置、GitHub SSH 连接脚本，以及 Feishu / cc-connect 的移动端接入说明。

接下来，这个仓库不再只是一组运维脚本，而是要升级为用户的第一版个人技术知识库主仓库。知识库需要同时服务三个场景：

1. 电脑端使用 Obsidian 进行 Markdown 写作、整理和检索。
2. Git 作为版本管理与跨设备同步基础。
3. GitHub Pages 提供一个仅公开首页和导航的轻量站点。

本阶段明确放弃以 Notion 为主库的方案，优先采用 `Markdown + Git + Obsidian + GitHub Pages`。

## 2. 目标

本次 V1 的目标是：

1. 将当前仓库整理为一个可长期维护的个人知识库根仓库。
2. 让服务器维护、移动端使用、项目知识、操作手册分别有清晰落点。
3. 保留现有脚本资产，不打乱现有可用流程。
4. 为以后继续扩展到更多项目、更多服务器、更多运行手册预留空间。
5. 通过 GitHub Pages 暴露一个公开导航首页，但不公开敏感运维细节。

## 3. 非目标

本阶段不做以下事情：

1. 不把整个知识库做成完整公开文档站。
2. 不引入 Notion 作为主知识库。
3. 不在本阶段接入复杂静态站点框架，如 Docusaurus、MkDocs 或 Astro。
4. 不把私密服务器配置、密钥、代理订阅或真实连接信息发布到公开页面。

## 4. 设计原则

### 4.1 主库优先

知识库的真实来源是本地 Markdown 仓库，而不是网页站点。GitHub Pages 只是公开入口，不是知识本体。

### 4.2 领域分区

仓库按知识领域分区，而不是按设备、时间或工具分区。这样更适合长期扩展，也更符合运维知识、项目知识、操作知识的自然边界。

### 4.3 可直接使用

目录设计必须让用户在手机、电脑、服务器三端都能快速定位信息，减少“文档在，但找不到”的情况。

### 4.4 敏感信息隔离

公开站点只展示安全内容。任何密钥、订阅地址、真实服务器登录信息、详细内部排障记录，都只保留在私有仓库文档或本地操作上下文中。

## 5. 仓库结构

V1 采用以下目录结构：

```text
/
├─ README.md
├─ README-feishu-codex.md
├─ CHANGELOG.md
├─ TODO.md
├─ docs/
│  ├─ server/
│  │  ├─ README.md
│  │  ├─ inventory.md
│  │  ├─ codex-cli.md
│  │  ├─ clash-proxy.md
│  │  ├─ cc-connect.md
│  │  ├─ github-ssh.md
│  │  └─ operations/
│  ├─ mobile/
│  │  ├─ README.md
│  │  ├─ feishu.md
│  │  ├─ connectbot.md
│  │  └─ mobile-workflow.md
│  ├─ projects/
│  │  ├─ README.md
│  │  └─ cloud-server-config.md
│  ├─ runbooks/
│  │  ├─ README.md
│  │  ├─ new-server-bootstrap.md
│  │  ├─ codex-diagnosis.md
│  │  ├─ proxy-troubleshooting.md
│  │  └─ feishu-bot-troubleshooting.md
│  └─ templates/
│     ├─ README.md
│     ├─ project-template.md
│     ├─ server-record-template.md
│     └─ incident-template.md
└─ site/
   ├─ index.md
   └─ assets/
```

## 6. 信息架构说明

### 6.1 根目录

- `README.md`：仓库总入口，也是 Obsidian 和 GitHub 浏览时的第一导航页。
- `README-feishu-codex.md`：保留为当前移动端使用手册，后续与 `docs/mobile/` 联动。
- `CHANGELOG.md`：记录知识库本身和关键运维配置的重要变化。
- `TODO.md`：记录下一步待办事项。

### 6.2 `docs/server/`

这是 V1 的核心目录，用于保存云端服务器知识。主要职责：

- 服务器资产清单
- Codex CLI 配置说明
- Clash 代理工作方式
- cc-connect / Feishu 接入说明
- GitHub SSH 连接与校验说明
- 服务器操作记录和后续运维文档

### 6.3 `docs/mobile/`

用于保存手机侧工作流说明。主要职责：

- Feishu 里如何使用 Codex
- ConnectBot 的连接方式和常见问题
- 手机上如何与服务器、Feishu、GitHub 使用链路配合

### 6.4 `docs/projects/`

用于保存项目级说明文档，而不是散乱的命令笔记。V1 先放当前知识库项目自己的说明，后续每新增一个业务项目，都可以在这里增加对应页面。

### 6.5 `docs/runbooks/`

用于保存可执行的操作手册。与普通说明文档的区别是：这些文档应该能指导一次实际操作，适合在故障、迁移、初始化、复盘时直接复用。

### 6.6 `docs/templates/`

用于保存后续复用模板，包括：

- 新项目文档模板
- 服务器记录模板
- 故障 / 事故复盘模板

### 6.7 `site/`

用于 GitHub Pages 的公开入口页。V1 只负责：

- 简介
- 公共导航
- 公开可分享的教程摘要

不负责完整私有知识库展示。

## 7. 首页设计

`README.md` 在 V1 中应承担四个主入口：

1. 服务器维护
2. 手机 / 飞书使用
3. 项目知识
4. 操作手册

要求：

- 在 Obsidian 中打开时层次清晰。
- 在 GitHub 仓库页直接浏览时能快速跳转。
- 在手机端查看时不需要长距离滚动才能知道知识库怎么用。

## 8. GitHub Pages 公开策略

V1 采用“仅公开首页导航”的策略。

### 8.1 可以公开的内容

- 知识库简介
- 公开索引页
- 项目级公开说明
- 不含敏感信息的经验型内容摘要

### 8.2 不公开的内容

- API Key
- 代理订阅地址
- 服务器登录信息
- SSH 私钥和敏感连接细节
- 面向内部排障的完整记录

## 9. 内容维护方式

### 9.1 电脑端

电脑端以 Obsidian 为主编辑器，适合：

- 长文维护
- 目录重构
- 模板沉淀
- 项目文档归档

### 9.2 手机端

手机端主要用于：

- 查看现有文档
- 通过 Feishu / ConnectBot 发起操作
- 补充轻量笔记

不把手机端作为主结构维护入口。

### 9.3 云端服务器

服务器端主要作为执行与验证节点，不作为知识库主写作端。服务器相关运行状态、配置结果、故障处理结论，应回流到 Markdown 知识库。

## 10. V1 首批优先文档

第一批应优先补齐以下文档：

1. `docs/server/inventory.md`
2. `docs/server/codex-cli.md`
3. `docs/server/clash-proxy.md`
4. `docs/server/cc-connect.md`
5. `docs/server/github-ssh.md`
6. `docs/mobile/mobile-workflow.md`
7. `docs/runbooks/new-server-bootstrap.md`

这些文档直接对应当前已经可运行的基础设施，是最容易产生复用价值的部分。

## 11. 实施范围

本设计文档批准后，第一轮实施应包含：

1. 创建知识库目录骨架。
2. 重写根目录 `README.md`，使其成为总导航页。
3. 将现有移动端使用说明与新目录结构对齐。
4. 创建首批领域 README 和关键占位文档。
5. 创建 GitHub Pages 首页骨架。
6. 保持现有远程脚本不被破坏，继续可用。

## 12. 风险与控制

### 风险 1：文档分散后找不到内容

控制方式：根目录 `README.md` 提供稳定导航；每个一级领域目录都提供自己的 `README.md`。

### 风险 2：公开站点误放敏感信息

控制方式：`site/` 只承载公开摘要，不直接复制服务器敏感文档；公开内容与私有知识内容分离维护。

### 风险 3：后续项目加入后结构失控

控制方式：统一通过 `docs/projects/` 和 `docs/templates/` 管理新增内容，避免在根目录持续堆叠零散文档。

## 13. 验收标准

V1 设计落地完成后，应满足以下标准：

1. 当前仓库可以被当作 Obsidian 知识库根目录直接使用。
2. 用户打开 `README.md` 即可理解知识库结构。
3. 服务器维护知识、移动端知识、项目知识、操作手册有明确分区。
4. GitHub Pages 可承载公开首页导航，但不会暴露敏感配置。
5. 当前已有的远程脚本和现有说明文件仍然保留并可继续演进。
