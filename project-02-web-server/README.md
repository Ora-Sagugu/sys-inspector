# 项目二：搭建 Web 服务器（Nginx）

## 安装与启动

```bash
sudo apt install -y nginx
sudo systemctl enable nginx
sudo systemctl start nginx
sudo systemctl status nginx
curl -I http://127.0.0.1
```

| 命令 | 说明 |
|------|------|
| `systemctl enable` | 开机自启 |
| `systemctl start` | 立即启动 |
| `systemctl status` | 状态与最近日志 |
| `curl -I` | 只查看 HTTP 响应头 |

## 部署本仓库站点

在仓库根目录执行：

```bash
sudo mkdir -p /var/www/sys-inspector
sudo cp project-02-web-server/site/index.html /var/www/sys-inspector/
sudo cp project-02-web-server/nginx/sys-inspector.conf /etc/nginx/sites-available/sys-inspector
sudo ln -sf /etc/nginx/sites-available/sys-inspector /etc/nginx/sites-enabled/
sudo nginx -t
sudo systemctl reload nginx
```

Windows 浏览器访问：http://localhost

| 命令 | 说明 |
|------|------|
| `sites-available` / `sites-enabled` | 可用配置 vs 已启用（Debian/Ubuntu 惯例） |
| `ln -sf` | 符号链接，`-f` 覆盖已有 |
| `nginx -t` | 测试配置语法 |
| `reload` | 不中断连接地重载配置 |

## 访问日志与错误日志

Nginx 默认日志路径：

- 访问日志：`/var/log/nginx/access.log`
- 错误日志：`/var/log/nginx/error.log`

实时查看：

```bash
sudo tail -f /var/log/nginx/access.log
sudo tail -f /var/log/nginx/error.log
```

### access.log 一行示例

```text
127.0.0.1 - - [15/May/2026:10:00:00 +0800] "GET / HTTP/1.1" 200 612 "-" "curl/8.5.0"
```

常见字段：客户端 IP、时间、请求行、状态码（如 200、404）、User-Agent。

项目三 [analyze.sh](../project-03-log-analysis/analyze.sh) 可统计 404 次数与 Top IP；无 nginx 环境时可用 `samples/nginx-access.log` 练习。
