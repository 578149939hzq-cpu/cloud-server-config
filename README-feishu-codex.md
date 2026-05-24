# Feishu + Codex 使用说明

这份说明是给你当前这套环境用的：

- 飞书负责聊天入口
- `cc-connect` 负责把飞书消息桥接到服务器
- `codex-cli` 负责在服务器上执行代码理解、修改和命令操作
- 当前项目工作目录是 `/root/my-codex-project-sync`

结合 OpenAI 官方 Codex 文档和 `cc-connect` 文档，可以把它理解成一句话：

> OpenAI 的 Codex 是一个运行在本地终端里的 coding agent，能在选定目录里读代码、改代码、跑命令；`cc-connect` 则把这个本地 agent 挂到飞书里，让你可以直接在飞书对话框里远程使用它。

## 0. 这份文档在知识库里的位置

如果你只想快速定位移动端相关内容，先看下面几页：

- [移动端总览](docs/mobile/README.md)
- [飞书使用](docs/mobile/feishu.md)
- [ConnectBot 使用](docs/mobile/connectbot.md)
- [移动工作流](docs/mobile/mobile-workflow.md)

这份 `README-feishu-codex.md` 继续保留为长文版手册，适合完整阅读。

## 1. 你在飞书里到底是在用什么

你在飞书里聊天时，不是在登录 Linux shell，也不是在“远程敲命令行”。

你实际上是在和一个飞书机器人对话，这个机器人把你的消息转发给服务器上的 Codex，再把结果发回飞书。

所以：

- 在 `ConnectBot` 里，你敲的是 Linux 命令，比如 `codex`、`systemctl status cc-connect`
- 在飞书机器人里，你发的是自然语言任务，或者 `cc-connect` 的斜杠命令，比如 `/help`、`/new`

这也是为什么在飞书里不要把它当 SSH 终端来用。

## 2. 第一次进飞书后怎么确认它是通的

建议按这个顺序试：

1. 发 `/help`
2. 发 `/current`
3. 发一句普通话术，比如：`请告诉我你当前绑定的工作目录和正在服务的项目名`

如果一切正常，你会看到：

- 机器人能返回可用命令
- 能告诉你当前会话
- 能理解自然语言，并且围绕当前项目工作

## 3. 在飞书里正确使用 Codex 的方式

### 3.1 最常见的用法：直接发自然语言任务

例如：

```text
请先阅读当前仓库结构，告诉我这两个子目录分别是做什么的，先不要改代码。
```

```text
帮我检查这个项目能不能直接启动，如果不能，告诉我缺什么。
```

```text
请在修改前先给我一个简短方案，再执行。
```

```text
只允许你查看和分析，不要写文件，不要安装依赖。
```

这类说法对 Codex 很友好，因为目标、范围和约束都清楚。

### 3.2 如果你要它改代码，最好把要求说完整

推荐写法：

```text
请在当前项目里搜索登录逻辑，找出手机号登录相关代码。
先说明你准备改哪些文件，再开始修改。
修改后告诉我你改了什么，并给出验证方法。
```

比起一句“改一下这个功能”，这种写法更稳。

### 3.3 如果你只是想让它查，不想让它动

直接说：

```text
只读分析，不要修改文件。
```

或者：

```text
先排查原因，先不要执行修复。
```

## 4. 飞书里常用的斜杠命令

下面这些是最实用的一批：

### 会话相关

```text
/new [名称]        新开一个会话
/list              列出当前项目的会话
/switch <id>       切换到指定会话
/current           查看当前会话
/history [n]       查看最近几条消息
/stop              停止当前执行
```

什么时候用：

- 上下文乱了，用 `/new`
- 想回到上一次任务，用 `/list` + `/switch`
- 任务跑太久或方向不对，用 `/stop`

### 工作目录相关

```text
/dir               查看当前工作目录
/dir <路径>        切换工作目录
/dir -             回到上一个目录
/cd <路径>         `/dir` 的兼容别名
```

你当前默认工作目录应当是：

```text
/root/my-codex-project-sync
```

如果以后你在服务器上又 clone 了别的仓库，就可以用 `/dir` 切过去。

### 模型、Provider、推理强度

```text
/provider          查看当前 Provider
/provider list     查看可用 Provider
/model             查看可用模型
/model switch <x>  切换模型
/reasoning         查看推理强度
/reasoning <等级>  切换推理强度
```

说明：

- `Provider` 可以理解成你现在走哪一个 API 服务
- `model` 是具体模型
- `reasoning` 是推理强度，通常越高越稳，但也可能更慢

### 权限模式

```text
/mode
/mode suggest
/mode auto-edit
/mode full-auto
/mode yolo
```

对 Codex 来说，常见含义可以这样理解：

- `suggest`：偏稳，可信命令自动执行，别的动作会征求确认
- `auto-edit`：更积极一些
- `full-auto`：自动通过更多操作，但仍依赖沙箱/环境保护
- `yolo`：基本不拦，风险最高

如果你只是日常在飞书里用，建议优先保持 `suggest`。

## 5. 当机器人向你要权限时，怎么回

`cc-connect` 文档里写得很直接：当 Agent 请求工具权限时，你可以回复：

```text
允许
拒绝
允许所有
```

建议你这样用：

- 不确定时，回 `允许`
- 明显不想做，回 `拒绝`
- 你非常确定当前任务可以一路放行时，才回 `允许所有`

如果你不想频繁确认，也可以先用：

```text
/mode auto-edit
```

或者：

```text
/mode full-auto
```

但这两种都比 `suggest` 更激进。

## 6. 我建议你在飞书里怎么提问

最稳的模板：

```text
目标：
范围：
限制：
输出要求：
```

比如：

```text
目标：帮我检查当前仓库能不能启动
范围：只看 /root/my-codex-project-sync
限制：先不要安装新依赖，不要改代码
输出要求：告诉我启动命令、报错点、修复建议
```

再比如：

```text
目标：给我把这个功能补上
范围：只改最少文件
限制：不要改无关代码，改之前先告诉我方案
输出要求：修改摘要 + 验证步骤
```

## 7. 推荐的实战用法

### 场景 1：看代码

```text
先阅读仓库结构，告诉我两个子项目分别做什么，列出关键入口文件。
```

### 场景 2：查 bug

```text
帮我排查为什么项目启动失败。先复现问题，再告诉我根因，暂时不要修。
```

### 场景 3：小改动

```text
在当前项目里找到 README 相关内容，补一段部署说明。先告诉我会改哪个文件，再执行。
```

### 场景 4：切新上下文

```text
/new 修复登录问题
```

### 场景 5：停下当前操作

```text
/stop
```

## 8. 几条很重要的使用习惯

### 8.1 不要在飞书里只发一个词：`codex`

因为飞书机器人不是 shell。

你应该发的是任务，例如：

```text
请检查当前目录有哪些文件
```

而不是：

```text
codex
```

### 8.2 想让它“先说方案再做”，要明确写出来

例如：

```text
先别改，先给我一个两三步的方案。
```

### 8.3 想让它只读，也要写出来

例如：

```text
仅分析，不修改，不安装。
```

### 8.4 大任务前最好新开会话

例如：

```text
/new 新增支付回调
```

这样上下文更干净。

## 9. 如果它在飞书里“像没反应一样”，先这样排查

先在飞书里试：

```text
/help
/current
/stop
```

如果还是不对，再进 `ConnectBot` 看服务器：

```bash
systemctl status cc-connect
journalctl -u cc-connect -n 100 --no-pager
```

如果是网络问题，再看代理：

```bash
proxy-status
proxy-on
proxy-off
```

### 9.1 GitHub 连接自检

这里有一个很容易混淆的点：

- `git/ssh` 层面连上 GitHub：表示这台服务器已经能 `clone`、`fetch`、`pull`、`push`
- Codex 口头上说“GitHub 没连接”：很多时候是在说它没有 GitHub App、OAuth 或账号级平台集成

这两者不是一回事。

对你当前这套环境来说，更重要的是第一种，也就是：

> 服务器能不能通过 `git` 和 `ssh` 正常访问 GitHub 仓库

你当前这台服务器的正常基线应当接近这样：

```text
仓库目录：/root/my-codex-project-sync
Git remote：git@github.com:578149939hzq-cpu/my-codex-project-sync.git
SSH 成功提示：Hi 578149939hzq-cpu! You've successfully authenticated, but GitHub does not provide shell access.
```

如果你想在飞书里自检，最推荐直接发下面这些话术。

#### 自检 1：只读检查 GitHub 是否连通

```text
请在当前工作目录做一次只读 GitHub 连接自检，不要修改文件，不要 push。
请依次检查：
1. git remote -v
2. git status --short --branch
3. ssh -T git@github.com
然后告诉我：
- 当前仓库是否已经绑定 GitHub remote
- SSH 是否认证成功
- 当前分支是否在跟踪远端分支
```

#### 自检 2：检查当前仓库是不是我预期的那个仓库

```text
请只读检查当前仓库的 GitHub 配置，不要修改任何内容。
告诉我：
- 当前工作目录
- git remote -v
- 当前分支
- origin 指向的是不是 git@github.com:578149939hzq-cpu/my-codex-project-sync.git
```

#### 自检 3：安全检查是否具备 push 权限

```text
请对当前仓库做一次 GitHub push 权限自检，但不要真正推送。
可以使用 dry-run。
请告诉我：
- 当前 remote 是否可写
- 当前 SSH 身份是否有 push 权限
- 如果现在执行 git push，理论上会不会被权限拒绝
```

如果你想再说得更明确一点，可以直接加一句：

```text
如果你认为“GitHub 没连接”，请区分回答：
1. 是 git/ssh 没连上
2. 还是只是没有 GitHub 平台级集成
```

#### 看到这些结果，一般就算正常

1. `git remote -v` 里出现：

```text
git@github.com:578149939hzq-cpu/my-codex-project-sync.git
```

2. `ssh -T git@github.com` 返回类似：

```text
Hi 578149939hzq-cpu! You've successfully authenticated, but GitHub does not provide shell access.
```

3. `git status --short --branch` 显示当前分支在跟踪远端，例如：

```text
## main...origin/main
```

如果上面这些都正常，但 Codex 还是说“GitHub 没连接”，通常它真正想表达的是：

- 没有 GitHub App / OAuth / 平台级账号绑定
- 不是说这台服务器不能用 GitHub

简单记一句：

> `git` 能用 GitHub，不等于 Codex 平台账号级绑定了 GitHub。

### 9.2 代理 / Clash 自检

你这台服务器当前代理服务是：

```text
clash-meta.service
```

当前常用代理开关是：

- `proxy-on`
- `proxy-off`
- `proxy-status`

在你这套环境里，很多外网能力都依赖代理，例如：

- `www.abaiapi.top`
- `github.com`
- 部分 OpenAI / ChatGPT 相关域名

如果你怀疑是代理问题，最推荐先做这几步。

#### 自检 1：查看代理当前是否开启

在 `ConnectBot` 里执行：

```bash
proxy-status
```

正常时你会看到类似：

```text
http_proxy=http://127.0.0.1:7890
https_proxy=http://127.0.0.1:7890
all_proxy=socks5h://127.0.0.1:7890
```

并且会显示 Clash 当前选中的节点组，比如：

```text
PROXY-AUTO
SG-HY2-A
```

#### 自检 2：检查 Clash 服务是否在运行

在 `ConnectBot` 里执行：

```bash
systemctl status clash-meta
```

正常时应该看到：

```text
Active: active (running)
```

#### 自检 3：让飞书里的 Codex 做一次只读网络检查

你可以直接在飞书里发：

```text
请做一次只读网络自检，不要修改文件。
请检查：
1. 当前是否设置了 http_proxy / https_proxy / all_proxy
2. 是否能访问 https://www.abaiapi.top/v1/models
3. 是否能访问 github.com
4. 如果访问失败，请区分是 DNS、直连、还是代理问题
```

#### 自检 4：如果怀疑代理没生效

先在 `ConnectBot` 里执行：

```bash
proxy-off
proxy-status
proxy-on
proxy-status
```

这样可以快速确认：

- 变量有没有真正切换
- 你现在到底是在走直连还是代理

#### 什么时候要优先怀疑代理

出现下面这些现象时，优先查代理：

1. 飞书机器人在线，但 Codex 执行外网请求很慢或超时
2. GitHub `clone/fetch` 偶尔失败
3. `abaiapi` 请求失败
4. 飞书里同一句任务，有时能跑、有时卡住

简单记一句：

> 服务在线，不代表外网可用；外网不通时，先查代理。

## 10. 你这套环境里，ConnectBot 还负责什么

飞书接好以后，日常聊天不需要一直开 `ConnectBot`。

`ConnectBot` 主要保留给这些场景：

- 看服务状态
- 重启 `cc-connect`
- 检查 `clash` 代理
- 直接进 Linux 做运维

常用命令：

```bash
systemctl status cc-connect
systemctl restart cc-connect
journalctl -u cc-connect -f
proxy-status
proxy-on
proxy-off
cd /root/my-codex-project-sync
codex
```

## 11. 三者关系图解

你现在这套移动端使用链路，可以简单理解成下面这样：

```text
飞书
  ↓
cc-connect
  ↓
Codex CLI
  ↓
Linux 工作目录 / Git / 外网 API
```

更具体一点：

1. 飞书
   - 你日常发消息的入口
   - 适合发任务、看结果、切会话、做轻量管理

2. cc-connect
   - 消息桥
   - 负责把飞书消息转给服务器上的 Agent
   - 负责把 Agent 输出再发回飞书

3. Codex CLI
   - 真正执行代码理解、改文件、跑命令的 Agent
   - 工作目录现在是 `/root/my-codex-project-sync`
   - 当前飞书侧已经和终端侧同步到：
     - `provider = abaiapi`
     - `model = gpt-5.5`
     - `reasoning_effort = xhigh`

4. Git / GitHub
   - 仓库同步层
   - 负责代码的 clone、fetch、pull、push
   - 这是仓库访问能力，不等于平台级 GitHub 账号绑定

5. Clash / 代理
   - 外网访问层
   - 影响 GitHub、API 服务、部分模型请求

所以如果你以后遇到问题，可以按这一层来想：

- 飞书没反应：先看 `cc-connect`
- 飞书能收消息但任务卡住：看 `Codex` 或代理
- 代码仓库操作失败：看 `git/GitHub`
- 外网请求失败：优先看 `Clash`

## 12. 我对“飞书里怎么用 Codex”的建议

这是结合 OpenAI 官方文档和 `cc-connect` 文档，再结合你当前部署方式得出的实用建议：

1. 把飞书当“任务入口”，不是当 shell
2. 普通任务直接自然语言描述
3. 需要控制风险时，明确写“只读”“先方案后执行”“不要安装依赖”
4. 用 `/new` 管理大任务上下文
5. 默认保持 `suggest` 模式更稳
6. 真要放权，再切 `/mode auto-edit` 或 `/mode full-auto`
7. 群聊里尽量别直接发敏感密钥、密码和完整配置

## 13. 参考资料

OpenAI 官方：

- [Codex CLI 文档](https://developers.openai.com/codex/cli)
- [Codex 介绍页](https://openai.com/codex/)

`cc-connect` 官方：

- [cc-connect 仓库](https://github.com/chenhg5/cc-connect)
- [Feishu 接入文档](https://github.com/chenhg5/cc-connect/blob/main/docs/feishu.md)
- [中文使用文档](https://github.com/chenhg5/cc-connect/blob/main/docs/usage.zh-CN.md)

## 14. 两句话总结

在飞书里，你应该“发任务”而不是“敲命令行”。

最常用的组合通常就是：

```text
/new
自然语言描述任务
/stop
/list
/switch
/dir
/mode
```
