# Linux 日志概览

## 两类日志

1. **journald（systemd）** — 结构化、按单元查询  
2. **文本文件** — `/var/log/` 下传统日志（nginx、syslog、cron 等）

## 常用命令

```bash
# 最近系统日志
journalctl -xe --no-pager | tail -20

# 列出日志目录
ls -la /var/log/

# Nginx 访问/错误日志（项目二安装后）
sudo tail -f /var/log/nginx/access.log
sudo tail -f /var/log/nginx/error.log
```

## 本项目中的集中路径

安装 [project-03-log-analysis](../project-03-log-analysis/) 中的 rsyslog 规则后，cron 等设施日志会汇总到：

- `/var/log/central/cron.log`

分析脚本可对 nginx `access.log` 或仓库内 `samples/` 示例文件运行。

## 多机扩展（学完本机后）

客户端 `/etc/rsyslog.d/99-forward.conf`：

```text
*.* @中心机IP:514
```

中心机需开启 514 接收并配置模板，详见项目三 README。
