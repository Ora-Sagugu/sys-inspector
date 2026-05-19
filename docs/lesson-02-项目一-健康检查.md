# 第 2 课：项目一 — 亲手看服务器「健不健康」

**目标：** 不用脚本，自己敲 6 组命令；再运行仓库里的脚本；最后设「每 5 分钟自动检查一次」。

开始前：

```text
命令：cd /mnt/d/ProgramData
```

再确认当前位置：

```text
命令：pwd
```

你应该看到：

```text
/mnt/d/ProgramData
```

如果你不明白为什么这样写，先看：[路径先看这里.md](路径先看这里.md)

---

## 2.1 主机叫什么、开了多久

```text
命令：hostname
```

**含义：** 这台机器的名字。

```text
命令：uptime
```

**你应该看到：** 类似 `up 2:30, load average: 0.00, 0.01, 0.05`  

**含义：** 开了多久；后面三个数是 **1 / 5 / 15 分钟** 的平均负载（数字越小越轻松）。

---

## 2.2 内存够不够用

```text
命令：free -h
```

**你应该看到：** 一张表，有 `Mem:`、`Swap:`，单位是 `Gi`、`Mi`。

**怎么读：**

- `total`：总共多少内存  
- `used`：已用  
- `available`：还能给程序用多少（**重点看这个**）  
- `-h`：用 G、M 这种好读的格式（**h**uman）

---

## 2.3 磁盘还剩多少

```text
命令：df -h /
```

**你应该看到：** 一行里有一列 `Use%`，比如 `15%`。

**含义：** 根分区 `/` 磁盘用了百分之几。超过 80% 就要注意。

只看数字（第二行、使用率列）可以这样：

```text
命令：df -h / | head -2
```

---

## 2.4 CPU 和负载（进阶一点）

```text
命令：cat /proc/loadavg
```

**含义：** 三个负载数字 + 一些内核信息。`/proc` 是 Linux 用文件形式暴露系统信息的地方。

```text
命令：top -bn1 | head -5
```

**含义：** `top` 看 CPU；`-bn1` 只刷一次；`head -5` 只看前 5 行。

---

## 2.5 运行仓库里的脚本（参考答案）

上面命令都成功后，运行我们写好的脚本（会一次性打印类似信息，并检查磁盘是否超过 80%）：

```text
命令：chmod +x ./Linux_learning/project-01-health-monitor/health_check.sh
```

**含义：** `chmod +x` = 允许这个文件当程序执行。

```text
命令：./Linux_learning/project-01-health-monitor/health_check.sh
```

**含义：** `./` = 运行当前目录下的这个文件。

**你应该看到：** 多段 `=== ... ===`，最后可能有 `=== Alerts ===`（磁盘很满时会有 `WARNING`）。

**想读懂脚本：** 用记事本或 VS Code 打开 `project-01-health-monitor/health_check.sh`，对照你刚敲的 `hostname`、`free`、`df` 找相同字眼。

---

## 2.6 定时每 5 分钟自动跑（cron）

如果你现在已经在 `GNU nano 8.7.1` 页面里，先看这个救急页：  
[nano-crontab-救急.md](nano-crontab-救急.md)

### 第一步：建日志目录

```text
命令：mkdir -p ./Linux_learning/project-01-health-monitor/logs
```

**你应该看到：** 没有输出，直接回到命令行。这表示创建成功。

### 第二步：确认你的用户名

```text
命令：whoami
```

你这里应该看到：

```text
h2959
```

所以后面的路径我已经全部替你写好，你不用再改用户名。

### 第三步：编辑定时任务

```text
命令：crontab -e
```

#### 如果出现选择编辑器

第一次可能会出现类似：

```text
Select an editor.  To change later, run 'select-editor'.
  1. /bin/nano
  2. /usr/bin/vim.basic
  3. /usr/bin/vim.tiny
Choose 1-3 [1]:
```

这时输入：

```text
1
```

然后按 Enter。`nano` 是最适合新手的编辑器。

#### 如果进入 GNU nano 8.7.1 页面

你会看到一个类似这样的页面：

```text
GNU nano 8.7.1

# Edit this file to introduce tasks to be run by cron.
# ...

^G Help      ^O Write Out      ^X Exit
```

这不是报错，这是 Linux 打开的文本编辑器。

用键盘方向键移动到最下面，粘贴下面这一整行：

```cron
*/5 * * * * /mnt/d/ProgramData/Linux_learning/project-01-health-monitor/health_check.sh >> /mnt/d/ProgramData/Linux_learning/project-01-health-monitor/logs/health.log 2>&1
```

**这一行在说什么：**

| 部分 | 意思 |
|------|------|
| `*/5 * * * *` | 每 5 分钟 |
| 后面路径 | 要执行的脚本 |
| `>> ... health.log` | 结果追加写到日志文件 |
| `2>&1` | 报错也写进同一个日志 |

#### 保存并退出 nano

按：

```text
Ctrl + O
```

底部会出现类似：

```text
File Name to Write: /tmp/crontab.xxxxxx/crontab
```

不要改任何字，直接按：

```text
Enter
```

然后退出：

```text
Ctrl + X
```

如果保存成功，你会回到普通命令行，并可能看到：

```text
crontab: installing new crontab
```

### 第四步：确认定时任务真的保存了

```text
命令：crontab -l
```

**你应该看到：** 刚才那一整行 `/mnt/d/ProgramData/Linux_learning/...health_check.sh...`。

### 第五步：先手动跑一次，确认脚本没问题

```text
命令：./Linux_learning/project-01-health-monitor/health_check.sh
```

**你应该看到：** `=== Host ===`、`=== Memory ===`、`=== Disk ===` 等内容。

### 第六步：等 5～6 分钟后看日志

```text
命令：tail ./Linux_learning/project-01-health-monitor/logs/health.log
```

**你应该看到：** 和手动运行脚本类似的输出。有内容就说明 cron 成功了。

实时盯着日志（按 `Ctrl+C` 退出）：

```text
命令：tail -f ./Linux_learning/project-01-health-monitor/logs/health.log
```

---

## 本课小结

你学会了：**看内存、看磁盘、看运行时间**，以及 **让 Linux 定时帮你跑脚本**。

---

## 下一课

打开 → **[lesson-03-项目二-网站.md](lesson-03-项目二-网站.md)**
