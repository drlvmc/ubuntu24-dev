# ubuntu24-dev

基于 Ubuntu 的开发环境容器镜像定义，通过 GitHub Actions 自动构建并发布到 GitHub Container Registry (GHCR)。

## 镜像结构

`Containerfile` 使用多阶段构建：

| Stage | 说明 |
| --- | --- |
| `base` | Ubuntu 24.04（清华源），预装基础开发工具：`build-essential`、`cmake`、`ninja`、`git`、`python3`、`gcc-arm-none-eabi`、`gcc-arm-linux-gnueabihf` 等 |
| `luckfox` | 在 `base` 之上安装嵌入式 Linux 交叉编译依赖，并克隆 [luckfox-pico](https://gitee.com/LuckfoxTECH/luckfox-pico) SDK |

## 本地构建（Podman）

```bash
# 构建 base 阶段
podman build -f Containerfile --target base -t ubuntu-dev:base .

# 构建完整 luckfox 阶段（会克隆 SDK，耗时较长）
podman build -f Containerfile --target luckfox -t ubuntu-dev:luckfox .
```

运行示例：

```bash
podman run --rm -it -v "$PWD:/workspace" -w /workspace ubuntu-dev:luckfox bash
```

## GitHub CI/CD

工作流文件：`.github/workflows/container-image.yml`

- **触发方式**
  - 推送到 `main` 且修改了 `Containerfile` 或工作流文件
  - Pull Request（仅构建不推送）
  - 手动触发（Actions → Container Image → Run workflow）
- **构建矩阵**：并行构建 `base`、`luckfox` 两个 target，使用 GitHub Actions 缓存加速
- **镜像发布**：非 PR 构建自动推送到 `ghcr.io/<owner>/<repo>`

### 镜像标签

| 标签 | 说明 |
| --- | --- |
| `base` / `luckfox` | 默认分支最新构建 |
| `<branch>-base` / `<branch>-luckfox` | 分支构建 |
| `sha-<commit>-base` / `sha-<commit>-luckfox` | 指定提交构建 |

拉取示例：

```bash
podman pull ghcr.io/<owner>/ubuntu18-dev:luckfox
```

> 首次发布后如无法匿名拉取，请在仓库的 Packages 设置中调整可见性，或先执行 `podman login ghcr.io`。

## 目录结构

```
.
├── .github/workflows/container-image.yml   # GitHub Actions 工作流
└── Containerfile                           # 镜像定义（base / luckfox）
```
