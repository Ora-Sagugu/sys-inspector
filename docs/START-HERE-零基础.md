# 零基础从这里开始

> 你不用先看懂整个仓库。按下面顺序，**一次只做一小步**，做完一步再打勾。

## 这份教程怎么用？

1. 在 Windows 按 `Win` 键，搜索 **「终端」** 或 **「Ubuntu」**，打开它。  
2. 下面每个「第 X 步」里，有一行 **`命令：`** —— 用鼠标选中、复制，粘贴到黑窗口里，按 **Enter**。  
3. 看「你应该看到」是否和说明差不多（数字、路径可能和你不一样，没关系）。  
4. 做完一课再打开下一课。

| 顺序 | 文档 | 你会学到什么 |
|------|------|----------------|
| 0 | 本文「第 0 课」 | 终端是什么、怎么进 Linux |
| 0.5 | [路径先看这里.md](路径先看这里.md) | 为什么有时是 `./Linux_learning/...` |
| 1 | [lesson-01-认识Linux与复制项目.md](lesson-01-认识Linux与复制项目.md) | `pwd` `ls` `cd`，把项目放到自己家目录 |
| 2 | [lesson-02-项目一-健康检查.md](lesson-02-项目一-健康检查.md) | 一条一条敲命令看 CPU、内存、磁盘 |
| 3 | [lesson-03-项目二-网站.md](lesson-03-项目二-网站.md) | 安装 Nginx，浏览器打开网页 |
| 4 | [lesson-04-项目三-日志.md](lesson-04-项目三-日志.md) | 看日志文件、用脚本统计 404 |
| 5 | [lesson-05-推送到GitHub.md](lesson-05-推送到GitHub.md) | 把学完的代码推到 GitHub |
| 5.5 | [按项目推送到GitHub.md](按项目推送到GitHub.md) | 项目一、二、三分别 commit + push |

如果你卡在 `GNU nano 8.7.1` 页面，先打开：  
[nano-crontab-救急.md](nano-crontab-救急.md)

脚本文件（`health_check.sh` 等）是**老师写好的参考答案**。建议你先按 lesson-02 **自己一条条敲命令**，搞懂后再运行脚本。

---

## 第 0 课：打开 Linux（5 分钟）

### 0.1 两个「世界」

- **Windows**：你平时用的桌面、资源管理器。  
- **Linux（Ubuntu）**：装在你电脑里的另一个系统，通过 **WSL** 运行。学服务器命令都在 Linux 里做。

### 0.2 打开 Ubuntu 黑窗口

**方法一（推荐）**  
开始菜单 → 搜索 **Ubuntu** → 打开。

**方法二**  
打开 **PowerShell**，输入：

```text
命令：wsl -d Ubuntu
```

按 Enter。窗口里会出现类似：

```text
yourname@电脑名:~$
```

最后一截 `yourname@...$` 叫 **提示符**，表示 Linux 在等你输入命令。

### 0.3 第一句 Linux 命令

```text
命令：whoami
```

**你应该看到：** 一串英文字母（你的 Linux 用户名），例如 `ora` 或 `h2959`。

**含义：** 「当前我是谁」。

再输入：

```text
命令：pwd
```

**你应该看到：** `/home/你的用户名`  

**含义：** **p**rint **w**orking **d**irectory = 我现在在哪个文件夹。

### 0.4 更新系统（第一次较慢，正常）

```text
命令：sudo apt update
```

- 可能会问密码：输入你在装 Ubuntu 时设的密码（**输入时屏幕不显示字符**，这是正常的），再按 Enter。  
- `sudo` = 用管理员权限做一次事。  
- `apt` = Ubuntu 装软件的商店。  
- `update` = 刷新商店商品列表，还没安装。

看到 `Reading package lists... Done` 之类，就成功了。

---

## 常见疑问

**Q：命令打错了怎么办？**  
按 `Ctrl + C` 取消当前行，重新输入。

**Q：提示 `command not found`？**  
检查有没有多打空格、少打字母；或上一步 `apt install` 没执行。

**Q：仓库在 `D:\ProgramData\Linux_learning`，和教程里的路径不一样？**  
现在教程已经统一使用这个位置。打开 Ubuntu 后先输入 `cd /mnt/d/ProgramData`，后面的命令就可以使用 `./Linux_learning/...`。

---

## 下一步

打开 → **[lesson-01-认识Linux与复制项目.md](lesson-01-认识Linux与复制项目.md)**
