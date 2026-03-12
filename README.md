# Mihomo Docker

使用 Docker 运行 mihomo + zashboard，通过 supervisord 管理进程。

## 组件

- **mihomo**: 代理核心
- **zashboard**: Web UI
- **supervisord**: 进程管理 (Golang 版本)

## 快速开始

### 1. 配置环境变量

```bash
cp .env.example .env
nano .env
```

修改 `MIHOMO_SECRET` 为您的 API 密钥。

### 2. 配置代理

编辑 `config/config.yaml`，添加您的代理配置。

### 3. 构建并运行

```bash
docker compose up -d --build
```

### 4. 访问 zashboard

```
http://<host>:18080/#/setup?hostname=localhost&port=19090&secret=your_secret_here
```

## 端口

| 服务 | 容器端口 | 默认宿主机端口 |
|------|----------|----------------|
| Web UI | 80 | 18080 |
| HTTP 代理 | 7891 | 17891 |
| SOCKS 代理 | 7890 | 17890 |
| API | 9090 | 19090 |

可通过 `.env` 文件修改宿主机端口。

## 数据持久化

| 宿主机 | 容器 | 说明 |
|--------|------|------|
| `./config` | `/root/.config/mihomo` | 配置文件 |
| `mihomo-data` (volume) | `/data` | 数据 |
| `mihomo-logs` (volume) | `/var/log` | 日志 |

## 管理

```bash
# 启动
docker compose up -d

# 查看状态
docker compose ps

# 查看日志
docker compose logs -f

# 重启
docker compose restart

# 停止
docker compose down

# 完全删除（含卷）
docker compose down -v
```

## GitHub Actions

推送到 main 分支或创建 tag 时自动构建镜像。

### 镜像地址

```
ghcr.io/<owner>/mihomo-docker:<tag>
```
