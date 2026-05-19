# 学习里程碑与推送建议

每完成一节，在 WSL 仓库目录执行 `git add`、`git commit`、`git push`。

| 推送点 | 内容 | 建议 commit message |
|--------|------|---------------------|
| 0 | 骨架 + docs | `chore: init monorepo skeleton` |
| 1 | health_check.sh 基础版 | `feat(p1): add basic health check script` |
| 2 | 阈值告警 | `feat(p1): add disk and memory alerts` |
| 3 | crontab 示例 + logs 占位 | `feat(p1): add crontab example` |
| 4 | 项目二 README + nginx 安装说明 | `docs(p2): nginx setup guide` |
| 5 | 站点与 nginx 配置副本 | `feat(p2): add static site and nginx config` |
| 6 | 访问日志说明 | `docs(p2): nginx access log guide` |
| 7 | logging-overview | `docs(p3): logging overview` |
| 8 | rsyslog 配置 | `feat(p3): add rsyslog central config` |
| 9 | analyze.sh + samples | `feat(p3): add log analysis script` |
| 10 | 项目联动 | `feat: integrate health check with log size` |
