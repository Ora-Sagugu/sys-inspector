#!/usr/bin/env bash
# 服务器健康监控脚本 — 采集 CPU/内存/磁盘/负载，并在超阈值时告警
set -euo pipefail

SCRIPT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
LOG_DIR="${SCRIPT_DIR}/logs"
HEALTH_LOG="${LOG_DIR}/health.log"

# 阈值（可按需修改）
DISK_WARN_PERCENT=80
MEM_WARN_PERCENT=90
LOG_SIZE_WARN_KB=5120

echo "=== Host: $(hostname) ==="
echo "=== Time: $(date -Iseconds) ==="

echo "=== Uptime ==="
uptime

echo "=== CPU (snapshot) ==="
top -bn1 | grep "Cpu(s)" || true

echo "=== Memory ==="
free -h

echo "=== Disk ==="
df -hT | grep -E '^/dev|Filesystem' || df -hT

echo "=== Load ==="
cat /proc/loadavg

echo "=== Alerts ==="
# 根分区磁盘使用率
df -h / | awk -v thresh="${DISK_WARN_PERCENT}" \
  'NR==2 {gsub(/%/,"",$5); if ($5+0 > thresh) print "WARNING: disk usage on / is", $5"%"}'

# 内存使用率（近似：used / (used+available)）
free | awk -v thresh="${MEM_WARN_PERCENT}" \
  '/^Mem:/ {used=$3; avail=$7; if (avail==0) avail=$4; total=used+avail; if (total>0 && (used*100/total) > thresh) printf "WARNING: memory usage ~%.0f%%\n", used*100/total}'

# 与本仓库日志联动：health.log 过大时提示（项目三可扩展到 central 日志）
if [[ -f "${HEALTH_LOG}" ]]; then
  log_kb=$(du -k "${HEALTH_LOG}" | cut -f1)
  if [[ "${log_kb}" -gt "${LOG_SIZE_WARN_KB}" ]]; then
    echo "WARNING: ${HEALTH_LOG} size is ${log_kb}KB (threshold ${LOG_SIZE_WARN_KB}KB)"
  fi
fi

central_cron="/var/log/central/cron.log"
if [[ -f "${central_cron}" ]]; then
  central_kb=$(du -k "${central_cron}" | cut -f1)
  if [[ "${central_kb}" -gt "${LOG_SIZE_WARN_KB}" ]]; then
    echo "WARNING: ${central_cron} size is ${central_kb}KB"
  fi
fi

echo "=== Done ==="
