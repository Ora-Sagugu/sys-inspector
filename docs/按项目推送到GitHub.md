# 按项目一个一个推送到 GitHub

目标仓库：

```text
https://github.com/Ora-Sagugu/sys-inspector.git
```

## 先理解一句话

GitHub 不是像网盘那样“单独上传一个文件夹”。

正确做法是：

```text
项目一做好 → 做一次 commit → push
项目二做好 → 再做一次 commit → push
项目三做好 → 再做一次 commit → push
```

这样 GitHub 上会有清楚的历史记录，你能看到自己每一步学了什么。

## 每次开始前固定进入项目目录

打开 Ubuntu 后先输入：

```bash
cd /mnt/d/ProgramData/Linux_learning
```

确认：

```bash
pwd
```

你应该看到：

```text
/mnt/d/ProgramData/Linux_learning
```

下面所有 Git 命令都在这个目录里执行。

---

## 第一次：准备 Git 仓库

只做一次。

### 1. 安装 git

```bash
sudo apt update
sudo apt install -y git
```

### 2. 设置你的 Git 名字和邮箱

把下面的邮箱换成你的 GitHub 邮箱：

```bash
git config --global user.name "h2959"
git config --global user.email "你的GitHub邮箱@example.com"
```

### 3. 初始化本地仓库

```bash
git init
```

你应该看到类似：

```text
Initialized empty Git repository
```

如果它说已经存在 `.git`，也没关系。

### 4. 连接远程 GitHub 仓库

先看有没有远程地址：

```bash
git remote -v
```

如果没有任何输出，执行：

```bash
git remote add origin https://github.com/Ora-Sagugu/sys-inspector.git
```

如果已经有 `origin`，但地址不对，执行：

```bash
git remote set-url origin https://github.com/Ora-Sagugu/sys-inspector.git
```

再检查：

```bash
git remote -v
```

你应该看到：

```text
origin  https://github.com/Ora-Sagugu/sys-inspector.git (fetch)
origin  https://github.com/Ora-Sagugu/sys-inspector.git (push)
```

---

## 推送项目一：服务器健康监控脚本

项目一做完后执行：

```bash
cd /mnt/d/ProgramData/Linux_learning
```

先看状态：

```bash
git status
```

把项目一和必要说明文档加入暂存区：

```bash
git add .gitignore .gitattributes README.md docs project-01-health-monitor
```

再看一次：

```bash
git status
```

你应该看到一批绿色文件。绿色意思是“准备提交”。

提交：

```bash
git commit -m "feat(p1): 完成服务器健康监控脚本"
```

第一次推送前统一分支名为 `main`：

```bash
git branch -M main
```

推送：

```bash
git push -u origin main
```

第一次可能弹出 GitHub 登录，按浏览器提示登录授权即可。

---

## 推送项目二：搭建 Web 服务器

项目二做完后执行：

```bash
cd /mnt/d/ProgramData/Linux_learning
```

查看改动：

```bash
git status
```

只添加项目二和你改过的说明：

```bash
git add README.md docs project-02-web-server
```

提交：

```bash
git commit -m "feat(p2): 完成 Nginx Web 服务器项目"
```

推送：

```bash
git push
```

---

## 推送项目三：集中式日志分析系统

项目三做完后执行：

```bash
cd /mnt/d/ProgramData/Linux_learning
```

查看改动：

```bash
git status
```

添加项目三和说明：

```bash
git add README.md docs project-03-log-analysis
```

提交：

```bash
git commit -m "feat(p3): 完成集中式日志分析项目"
```

推送：

```bash
git push
```

---

## 每次 push 成功应该看到什么

成功时一般会看到类似：

```text
Enumerating objects: ...
Writing objects: 100%
To https://github.com/Ora-Sagugu/sys-inspector.git
   xxxxxxx..yyyyyyy  main -> main
```

然后打开：

```text
https://github.com/Ora-Sagugu/sys-inspector
```

刷新页面，就能看到你刚推上去的内容。

## 如果提示 nothing to commit

看到：

```text
nothing to commit, working tree clean
```

意思是：没有新改动，不需要提交。

## 如果提示 Authentication failed

GitHub 现在不能用账号密码直接推送。

你需要登录 GitHub 后按提示授权，或者使用 Personal Access Token。第一次遇到这个提示时，把完整错误发给我，我再带你一步一步处理。
