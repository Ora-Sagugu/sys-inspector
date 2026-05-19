# WSL2 环境配置

## 进入 Ubuntu

在 Windows Terminal 或 PowerShell：

```bash
wsl -d Ubuntu
```

## 启用 systemd（项目二、三需要）

若 `systemctl status nginx` 报错，在 Windows 用户目录创建或编辑 `%USERPROFILE%\.wslconfig`：

```ini
[boot]
systemd=true
```

然后在 PowerShell 执行：

```powershell
wsl --shutdown
```

重新打开 Ubuntu，验证：

```bash
systemctl --version
```

## 当前教程使用的项目位置

你的项目现在在 Windows：

```text
D:\ProgramData\Linux_learning
```

在 WSL / Ubuntu 里对应：

```text
/mnt/d/ProgramData/Linux_learning
```

所以每次打开 Ubuntu 后，建议先输入：

```bash
cd /mnt/d/ProgramData
```

然后教程里的命令会使用 `./Linux_learning/...`。

## 端口访问

WSL2 通常将 Linux 的 80 端口转发到 Windows 的 `localhost`。浏览器访问：

- http://localhost

## 常用包（首次）

```bash
sudo apt update && sudo apt upgrade -y
sudo apt install -y git curl wget vim htop tree net-tools nginx rsyslog cron
```
