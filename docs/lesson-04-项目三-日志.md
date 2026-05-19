# 第 4 课：项目三 — 日志在哪里、怎么统计

**目标：** 知道系统日志在哪；用示例文件练习 `grep`；运行分析脚本；可选安装 rsyslog 汇总 cron 日志。

开始前：

```text
命令：cd /mnt/d/ProgramData
```

确认：

```text
命令：pwd
```

你应该看到：

```text
/mnt/d/ProgramData
```

---

## 4.1 日志在哪？

### 方式 A：systemd 日记（journal）

```text
命令：journalctl -n 10 --no-pager
```

**含义：** 看最近 10 条系统日志。`-n 10` = 最近 10 条。

### 方式 B：传统文件夹

```text
命令：ls /var/log
```

**你应该看到：** 很多 `.log` 名字。项目二装过 Nginx 后，会有 `nginx` 文件夹或 `nginx` 相关文件。

```text
命令：ls /var/log/nginx
```

（若目录存在）里面有 `access.log`、`error.log`。

更详细的说明可看：[logging-overview.md](logging-overview.md)（**学完本课再看也行**）。

---

## 4.2 用 grep 找「404」

仓库里有**假数据**练习，不依赖你真装了网站：

```text
命令：grep ' 404 ' ./Linux_learning/project-03-log-analysis/samples/nginx-access.log
```

**你应该看到：** 几行里包含 `404`。

数一共有几条 404：

```text
命令：grep -c ' 404 ' ./Linux_learning/project-03-log-analysis/samples/nginx-access.log
```

**含义：** `grep` = 在文件里搜关键字；`-c` = 只输出匹配行数。

---

## 4.3 运行分析脚本

```text
命令：chmod +x ./Linux_learning/project-03-log-analysis/analyze.sh
```

```text
命令：./Linux_learning/project-03-log-analysis/analyze.sh
```

**你应该看到：**

- `404 count`：3（和示例文件一致）  
- `Top 10 client IPs`：哪个 IP 访问最多  

分析真实 Nginx 日志（若你已装 Nginx）：

```text
命令：sudo ./Linux_learning/project-03-log-analysis/analyze.sh /var/log/nginx/access.log nginx
```

分析 cron 风格示例：

```text
命令：./Linux_learning/project-03-log-analysis/analyze.sh ./Linux_learning/project-03-log-analysis/samples/cron-central.log cron
```

---

## 4.4（可选）rsyslog 把 cron 日志汇总到一个文件

```text
命令：sudo apt install -y rsyslog
```

```text
命令：sudo mkdir -p /var/log/central
```

```text
命令：sudo cp ./Linux_learning/project-03-log-analysis/rsyslog/50-central.conf /etc/rsyslog.d/
```

```text
命令：sudo systemctl restart rsyslog
```

等几分钟后：

```text
命令：sudo tail /var/log/central/cron.log
```

可能有 cron 相关行（机器空闲时也可能很少）。

**和项目一的联系：** 再运行一次 `health_check.sh`，若 central 日志文件很大，可能打印 `WARNING`。

---

## 本课小结

| 命令 | 记住 |
|------|------|
| `grep 词 文件` | 在文件里搜 |
| `grep -c` | 数有多少行匹配 |
| `tail 文件` | 看文件最后几行 |
| `analyze.sh` | 统计 404 和 Top IP |

---

## 下一课

打开 → **[lesson-05-推送到GitHub.md](lesson-05-推送到GitHub.md)**
