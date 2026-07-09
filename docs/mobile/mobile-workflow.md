# 移动工作流

## 链路

```text
电脑 Obsidian
  <-> Syncthing
  <-> 手机 Obsidian
```

## 知识沉淀链路

```text
安卓 Obsidian
  <-> Syncthing
  <-> 电脑 Obsidian

电脑 Git -> GitHub 只是可选备份
```

## 推荐流程

1. 电脑和手机都打开同一个 Syncthing 同步目录作为 Obsidian vault
2. 手机上负责随手记录和查看
3. 电脑上负责整理结构和处理冲突
4. 需要版本历史时，电脑端再推送到 GitHub

## 分工

- 手机 Obsidian：移动阅读和轻编辑入口
- Obsidian：长期知识整理入口
- Syncthing：电脑和手机之间的同步入口
- 电脑 Git：可选备份与版本历史入口

## 原则

不要把手机当 Git 主终端，也不要再依赖已停用的服务器。当前最稳的主线是电脑和手机直接同步同一个本地 vault。
