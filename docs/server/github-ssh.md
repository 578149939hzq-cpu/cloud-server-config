# GitHub SSH

## 当前职责

服务器通过 SSH 与 GitHub 仓库交互，用于 clone、fetch、pull 和 push。

## 常用检查

```bash
ssh -T git@github.com
git remote -v
git status --short --branch
```

## 判断标准

1. `ssh -T git@github.com` 返回认证成功提示
2. `git remote -v` 指向预期仓库
3. 当前分支与远端分支关系清晰

## 注意

“GitHub 能通过 git/ssh 使用”和“Codex 平台级集成 GitHub”不是一回事，排障时要分开判断。
