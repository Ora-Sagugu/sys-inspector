# 第 1 课：认识几个命令 + 把项目放进 Linux

**目标：** 会看文件夹、会进入文件夹、确认项目在 `/mnt/d/ProgramData/Linux_learning`。

---

## 1.1 看当前文件夹里有什么

```text
命令：pwd
```

记下路径，一般是 `/home/你的用户名`。

```text
命令：ls
```

**你应该看到：** 几行名字，可能有 `Documents` 等。

**含义：** **l**i**s**t = 列出当前目录下的文件和文件夹。

想看详细一点（带大小、日期）：

```text
命令：ls -l
```

---

## 1.2 进入家目录（复习）

```text
命令：cd ~
```

**含义：** `cd` = **c**hange **d**irectory 换目录；`~` 是「我家」的简写。

```text
命令：pwd
```

应显示 `/home/你的用户名`。

---

## 1.3 找到你的学习项目

你电脑上已有文件夹：

```text
D:\ProgramData\Linux_learning
```

它在 Ubuntu / WSL 里对应：

```text
/mnt/d/ProgramData/Linux_learning
```

先进入它的上一级：

```text
命令：cd /mnt/d/ProgramData
```

再看看有没有 `Linux_learning`：

```text
命令：ls
```

你应该能看到：

```text
Linux_learning
```

进入项目：

```text
命令：cd /mnt/d/ProgramData/Linux_learning
```

再确认：

```text
命令：pwd
```

你应该看到：

```text
/mnt/d/ProgramData/Linux_learning
```

查看项目里面有什么：

```text
命令：ls
```

应能看到：`README.md`、`docs`、`project-01-health-monitor` 等。

**路径含义简要：**

| 部分 | 意思 |
|------|------|
| `/mnt/d/...` | Windows 的 D 盘在 Linux 里的入口 |
| `/mnt/d/ProgramData` | `D:\ProgramData` |
| `/mnt/d/ProgramData/Linux_learning` | `D:\ProgramData\Linux_learning` |

以后每次新开 Ubuntu，建议先执行：

```text
命令：cd /mnt/d/ProgramData
```

如果后面的命令写的是 `./Linux_learning/...`，就表示从这里开始找。

---

## 1.4 安装后面要用的工具（一次即可）

确保你在项目目录：

```text
命令：cd /mnt/d/ProgramData/Linux_learning
```

安装 git 等（需要几分钟）：

```text
命令：sudo apt update
```

```text
命令：sudo apt install -y git curl vim
```

| 软件 | 干什么用 |
|------|----------|
| git | 和 GitHub 同步代码 |
| curl | 后面测试网站用 |
| vim | 编辑文本（可先会 `crontab -e` 即可） |

---

## 1.5 检查 systemd（项目二、三需要）

```text
命令：systemctl --version
```

**若能看到版本号：** 很好，继续下一课。

**若提示 command not found 或 Failed to connect to bus：**

1. 在 Windows 用记事本打开：`C:\Users\你的Windows用户名\.wslconfig`  
2. 写入：

```ini
[boot]
systemd=true
```

3. 在 **PowerShell** 执行：`wsl --shutdown`  
4. 重新打开 Ubuntu，再试 `systemctl --version`。

---

## 本课小结

| 命令 | 记住这一句话 |
|------|----------------|
| `pwd` | 我在哪 |
| `ls` | 这里有什么 |
| `cd 路径` | 我去哪 |
| `cd ~` | 回家目录 |
| `cp -r 源 目标` | 复制文件夹 |

---

## 下一课

打开 → **[lesson-02-项目一-健康检查.md](lesson-02-项目一-健康检查.md)**
