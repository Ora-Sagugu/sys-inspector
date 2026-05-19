# 项目一：服务器健康监控

## 功能

- 采集主机名、运行时间、CPU、内存、磁盘、负载
- 磁盘使用率超过 80% 时输出 `WARNING`
- 内存使用率超过 90% 时输出 `WARNING`
- 可选：检测 `logs/health.log` 与 `/var/log/central/cron.log` 体积（与项目三联动）

## 运行

```bash
cd /mnt/d/ProgramData
chmod +x ./Linux_learning/project-01-health-monitor/health_check.sh
./Linux_learning/project-01-health-monitor/health_check.sh
```

## 定时任务

```bash
crontab -e
```

参考 [crontab.example](crontab.example)，里面已经写好你的当前项目路径。

验证：

```bash
tail -f /mnt/d/ProgramData/Linux_learning/project-01-health-monitor/logs/health.log
```

## 关键命令

| 命令/概念 | 说明 |
|-----------|------|
| `set -euo pipefail` | 遇错退出、未定义变量报错、管道失败即失败 |
| `df -h` | 磁盘人类可读 |
| `free -h` | 内存人类可读 |
| `awk` | 按列处理 `df`/`free` 输出做阈值判断 |
| `crontab -e` | 编辑当前用户定时任务 |
| `>> file 2>&1` | 标准输出与错误都追加到文件 |
