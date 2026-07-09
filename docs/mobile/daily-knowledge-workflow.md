# 我的知识库日常使用说明

## 这份说明是干什么的

这不是设计文档，也不是运维手册。

这份说明只回答四个日常问题：

1. 我平时去哪里看知识库
2. 我平时去哪里写东西
3. 我什么时候需要同步
4. 我什么时候需要备份到 GitHub

## 我平时怎么看

### 电脑上怎么看

电脑上的主入口是 Obsidian。

建议直接把这个目录当成一个 vault 打开：

```text
D:\UserData\Documents\云端服务器配置
```

日常浏览顺序建议是：

1. 先看 `README.md`
2. 再按主题进入 `docs/server/`、`docs/mobile/`、`docs/runbooks/`
3. 找具体内容时直接用 Obsidian 搜索

你可以把它理解成：

- `README.md` 是总入口
- `docs/*/README.md` 是分区入口
- 具体 `.md` 文件是正文内容

### 手机上怎么看

手机上的 Obsidian 更适合：

- 临时查一条流程
- 看某篇手册
- 补一句笔记
- 记一个想法

它不是主整理端，更像一个随身阅读器和轻写作入口。

如果你手机打开后是一片空白，先看：

- [安卓 + Windows 免费同步方案](obsidian-syncthing-setup.md)

## 我平时怎么维护

### 什么内容应该写进知识库

优先写下面这些：

- 已经重复出现的问题和解决方法
- 服务器配置结果
- 以后还会再用的命令或流程
- 飞书、ConnectBot、Codex 的使用经验
- 项目结构、部署方式、排障结论

### 应该写到哪里

- 服务器相关：`docs/server/`
- 手机 / 飞书相关：`docs/mobile/`
- 操作步骤：`docs/runbooks/`
- 项目说明：`docs/projects/`

如果你一时拿不准，就先写到最接近的目录，后面再整理，不要因为“放哪儿”卡住。

## 我每天最常用的工作流

### 场景 1：电脑上整理知识

1. 打开 Obsidian
2. 进入这个 vault
3. 从 `README.md` 找到目标分区
4. 写新笔记或补充现有笔记
5. 等 Syncthing 同步到手机
6. 需要版本历史时再备份到 GitHub

### 场景 2：手机上临时记录

1. 手机上打开 Obsidian
2. 记一条简短内容，或者补充某篇已有文档
3. 打开 Syncthing，让内容同步回电脑
4. 后面回到电脑再统一整理

### 场景 3：我想让电脑和手机内容保持一致

1. 电脑和手机都打开 Syncthing
2. 等对应文件夹显示 `Up to Date`
3. 电脑 Obsidian 和手机 Obsidian 都打开同一个同步目录

### 场景 4：我想保留 GitHub 版本历史

1. 先确认手机内容已经同步回电脑
2. 在电脑端检查差异
3. 再运行同步脚本提交并推送到 GitHub

## 我什么时候需要同步

不是每写一句都要同步。

更适合在这些时候同步：

- 补完一篇笔记后
- 改完一个流程后
- 换设备继续写之前
- 一天工作收尾时

## 我怎么同步

日常同步靠 Syncthing 自动完成。你只需要确认电脑和手机对应文件夹都是 `Up to Date`。

如果需要备份到 GitHub，电脑端进入这个仓库后，运行：

```powershell
powershell -NoProfile -ExecutionPolicy Bypass -File .\sync-knowledge-base.ps1 -Message "docs: update notes" -Push
```

这一步会把知识库相关文件提交并推送到 GitHub。服务器已停用，不再需要 `git pull`。

如果你现在想先解决“手机为什么没有内容”，先按这篇来配置：

- [安卓 + Windows 免费同步方案](obsidian-syncthing-setup.md)

## 一句话记住这套分工

- 电脑 Obsidian：主阅读、主写作、主整理
- 手机 Obsidian：随手看、随手记、轻补充
- Syncthing：电脑和手机之间的同步工具
- GitHub：可选备份和版本历史

## 最简单的使用原则

当你犹豫的时候，先按下面这条走：

1. 先写下来
2. 先放进 `docs/`
3. 回头再整理目录
4. 需要时再同步

比起“结构完美”，更重要的是先把知识留下来。
