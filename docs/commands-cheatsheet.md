# 关键命令速查

## 文件与权限

| 命令 | 说明 |
|------|------|
| `chmod +x script.sh` | 添加可执行权限 |
| `mkdir -p dir` | 递归创建目录 |

## 系统信息

| 命令 | 说明 |
|------|------|
| `hostname` | 主机名 |
| `uptime` | 运行时间与负载 |
| `free -h` | 内存使用（人类可读） |
| `df -hT` | 磁盘与文件系统类型 |
| `cat /proc/loadavg` | 1/5/15 分钟负载 |

## 服务管理（systemd）

| 命令 | 说明 |
|------|------|
| `systemctl start nginx` | 启动服务 |
| `systemctl enable nginx` | 开机自启 |
| `systemctl status nginx` | 查看状态 |
| `systemctl reload nginx` | 重载配置 |

## 定时任务

| 命令 | 说明 |
|------|------|
| `crontab -e` | 编辑当前用户 cron |
| `*/5 * * * *` | 每 5 分钟执行 |

## 日志

| 命令 | 说明 |
|------|------|
| `journalctl -xe` | 查看 systemd 日志 |
| `tail -f file.log` | 实时跟踪日志 |
| `grep pattern file` | 过滤行 |
| `awk '{print $1}'` | 按列处理 |

## Git 推送

```bash
git status
git add <files>
git commit -m "feat(p1): message"
git push origin main
```
