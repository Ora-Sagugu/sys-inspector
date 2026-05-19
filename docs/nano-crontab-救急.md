# nano / crontab 救急页

如果你现在卡在 `GNU nano 8.7.1` 页面，不要慌。你现在大概率是在编辑 `crontab` 定时任务。

## 先看你想做哪一种

### 情况 A：我不想保存，想先退出

按键顺序：

```text
Ctrl + X
```

如果底部出现：

```text
Save modified buffer?
```

意思是：「要保存修改吗？」

按：

```text
N
```

然后你会回到普通命令行，看到类似：

```text
h2959@电脑名:/mnt/d/ProgramData$
```

### 情况 B：我想保存项目一的定时任务

确认 nano 页面里有这一整行：

```cron
*/5 * * * * /mnt/d/ProgramData/Linux_learning/project-01-health-monitor/health_check.sh >> /mnt/d/ProgramData/Linux_learning/project-01-health-monitor/logs/health.log 2>&1
```

如果没有，就把上面这一整行复制进去。

然后按键顺序：

```text
Ctrl + O
```

底部会出现类似：

```text
File Name to Write: /tmp/crontab.xxxxxx/crontab
```

意思是：「要写入这个文件名吗？」不用改，直接按：

```text
Enter
```

然后退出 nano：

```text
Ctrl + X
```

如果保存成功，命令行通常会显示：

```text
crontab: installing new crontab
```

然后你会回到普通命令行：

```text
h2959@电脑名:/mnt/d/ProgramData$
```

## nano 底部那些奇怪符号是什么意思？

nano 底部常见：

```text
^G Help   ^O Write Out   ^X Exit
```

这里的 `^` 不是让你输入 `^` 字符，而是表示 `Ctrl`。

| nano 显示 | 你真正要按 |
|-----------|------------|
| `^O Write Out` | `Ctrl + O`，保存 |
| `^X Exit` | `Ctrl + X`，退出 |
| `^G Help` | `Ctrl + G`，帮助 |

## 退出后检查 cron 是否存在

回到普通命令行后输入：

```bash
crontab -l
```

你应该能看到这一行：

```cron
*/5 * * * * /mnt/d/ProgramData/Linux_learning/project-01-health-monitor/health_check.sh >> /mnt/d/ProgramData/Linux_learning/project-01-health-monitor/logs/health.log 2>&1
```

如果能看到，说明定时任务已经设置好了。

## 等 5 分钟后检查日志

输入：

```bash
tail /mnt/d/ProgramData/Linux_learning/project-01-health-monitor/logs/health.log
```

如果看到很多 `=== Host ===`、`=== Memory ===`、`=== Disk ===` 这样的内容，就成功了。
