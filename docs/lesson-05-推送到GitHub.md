# 第 5 课：把学习成果推到 GitHub

**目标：** 在 Linux 里配置 git，把 `D:\ProgramData\Linux_learning` 的改动推到  
https://github.com/Ora-Sagugu/sys-inspector

如果你想按“项目一、项目二、项目三”分别推送，优先看：  
[按项目推送到GitHub.md](按项目推送到GitHub.md)

---

## 5.1 配置你的名字（只做一次）

```text
命令：cd /mnt/d/ProgramData/Linux_learning
```

```text
命令：git config --global user.name "h2959"
```

```text
命令：git config --global user.email "你的邮箱@example.com"
```

---

## 5.2 若文件夹还不是 git 仓库

如果这个文件夹还没有 `.git`，就需要初始化。

进入项目目录：

```text
命令：cd /mnt/d/ProgramData/Linux_learning
```

```text
命令：git init
```

```text
命令：git remote add origin https://github.com/Ora-Sagugu/sys-inspector.git
```

如果提示 `remote origin already exists`，说明已经有远程地址。改成正确地址：

```text
命令：git remote set-url origin https://github.com/Ora-Sagugu/sys-inspector.git
```

---

## 5.3 按项目推送

GitHub 不是像网盘那样“上传某个文件夹”。我们用这种方式实现“一个项目一个项目推送”：

```text
项目一完成 → commit 一次 → push 一次
项目二完成 → commit 一次 → push 一次
项目三完成 → commit 一次 → push 一次
```

### 推送项目一

```text
命令：cd /mnt/d/ProgramData/Linux_learning
```

看有哪些改动：

```text
命令：git status
```

红色 = 还没纳入版本；绿色 = 已准备好提交。

添加项目一和必要文档：

```text
命令：git add .gitignore .gitattributes README.md docs project-01-health-monitor
```

再查看：

```text
命令：git status
```

提交：

```text
命令：git commit -m "feat(p1): 完成服务器健康监控脚本"
```

推到 GitHub：

```text
命令：git push -u origin main
```

若提示分支叫 `master` 而不是 `main`：

```text
命令：git branch -M main
```

```text
命令：git push -u origin main
```

**第一次 push** 可能弹出浏览器让你登录 GitHub，按提示授权即可。

### 推送项目二

```text
命令：git add README.md docs project-02-web-server
命令：git commit -m "feat(p2): 完成 Nginx Web 服务器项目"
命令：git push
```

### 推送项目三

```text
命令：git add README.md docs project-03-log-analysis
命令：git commit -m "feat(p3): 完成集中式日志分析项目"
命令：git push
```

## 5.5 登录失败时

若 `git push` 要密码但总失败，GitHub 已不支持账号密码推送，需要 **Personal Access Token** 或 **SSH 密钥**。  
在 GitHub 网站：Settings → Developer settings → Personal access tokens，生成后当密码粘贴。

零基础可先搜「GitHub personal access token git push」按图文做一遍。

---

## 全部学完

回到 [START-HERE-零基础.md](START-HERE-零基础.md) 对照表格打勾。  
命令速查：[commands-cheatsheet.md](commands-cheatsheet.md)（当字典用，不必背）。
