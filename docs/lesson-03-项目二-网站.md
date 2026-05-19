# 第 3 课：项目二 — 搭一个能打开的网页

**目标：** 安装 Nginx，在浏览器里打开你自己放的 `index.html`。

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

## 3.1 安装 Nginx

```text
命令：sudo apt install -y nginx
```

安装完成后启动：

```text
命令：sudo systemctl start nginx
```

```text
命令：sudo systemctl status nginx
```

**你应该看到：** 绿色 `active (running)`。按 `q` 退出状态页。

| 命令 | 一句话 |
|------|--------|
| `systemctl start nginx` | 现在启动 |
| `systemctl enable nginx` | 以后开机自动启动（可选） |
| `systemctl status nginx` | 看是否在跑 |

**先测试默认页：**

```text
命令：curl -I http://127.0.0.1
```

**你应该看到：** 第一行有 `HTTP/1.1 200` 或 `HTTP/1.1 404`（有响应就行）。

在 **Windows 浏览器** 打开：http://localhost  
可能看到 “Welcome to nginx” —— 说明 Web 服务已经在工作。

---

## 3.2 放上你自己的网页

仓库里已经有一个页面：

```text
命令：ls ./Linux_learning/project-02-web-server/site/
```

应看到 `index.html`。

把它复制到 Nginx 用的目录（需要管理员）：

```text
命令：sudo mkdir -p /var/www/sys-inspector
```

```text
命令：sudo cp ./Linux_learning/project-02-web-server/site/index.html /var/www/sys-inspector/
```

**含义：** 网站文件放在 `/var/www/sys-inspector/`，这是 Linux 里常见的网站根目录。

---

## 3.3 告诉 Nginx 用我们的配置

```text
命令：sudo cp ./Linux_learning/project-02-web-server/nginx/sys-inspector.conf /etc/nginx/sites-available/sys-inspector
```

```text
命令：sudo ln -sf /etc/nginx/sites-available/sys-inspector /etc/nginx/sites-enabled/
```

**含义：** `sites-available` = 所有配置；`sites-enabled` = 已启用的配置；`ln -s` = 做一个快捷方式把它启用。

检查配置有没有写错：

```text
命令：sudo nginx -t
```

**你应该看到：** `syntax is ok` 和 `test is successful`。

```text
命令：sudo systemctl reload nginx
```

**含义：** 不关掉服务，重新加载配置。

---

## 3.4 在浏览器里验收

再次打开：**http://localhost**

**你应该看到：** 标题 **sys-inspector lab**（不是我们复制前的默认 Nginx 欢迎页，若仍显示默认页，见下方「排错」）。

---

## 3.5 看访问日志（为项目三铺垫）

有人访问网站时，Nginx 会写一行记录：

```text
命令：sudo tail -5 /var/log/nginx/access.log
```

**一行里常见内容：** 谁（IP）、什么时间、请求了什么、返回码（200 成功、404 找不到）。

在浏览器多刷新几次 localhost，再执行上面命令，行数会变多。

---

## 排错

| 现象 | 可以试试 |
|------|----------|
| `systemctl` 报错 | 回到 lesson-01 启用 systemd |
| 浏览器打不开 | WSL 里 `curl -I http://127.0.0.1` 是否通 |
| 还是默认 Nginx 页 | `ls /etc/nginx/sites-enabled/` 是否有 `sys-inspector`；`sudo nginx -t` |

---

## 下一课

打开 → **[lesson-04-项目三-日志.md](lesson-04-项目三-日志.md)**
