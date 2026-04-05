# loongarch64-cross-compile

[![Build and Publish Docker Image](https://github.com/maikebing/loongarch64-cross-compile/actions/workflows/docker-publish.yml/badge.svg)](https://github.com/maikebing/loongarch64-cross-compile/actions/workflows/docker-publish.yml)
[![Test Cross-Compilation](https://github.com/maikebing/loongarch64-cross-compile/actions/workflows/test.yml/badge.svg)](https://github.com/maikebing/loongarch64-cross-compile/actions/workflows/test.yml)

LoongArch64 (Loongson 龙芯) cross-compilation environment, usable as both a Docker image and a GitHub Action.

龙芯 LoongArch64 交叉编译环境，可作为 Docker 镜像或 GitHub Action 使用。

## Features / 特性

- **Docker image**: Based on **Debian trixie-slim**, installs `gcc-loongarch64-linux-gnu` via apt
- **GitHub Action**: Downloads the [official Loongson cross-toolchain](https://github.com/loongson/build-tools) (GCC 15.1.0), with caching for fast subsequent runs
- Provides GCC, G++, binutils, make, cmake, ninja-build and common build tools
- Pre-configured cross-compilation environment variables (`CROSS_COMPILE`, `CC`, `CXX`, etc.)
- Usable as a **GitHub Action** (composite action for `ubuntu-24.04` runners)
- Usable as a **Docker container** in CI/CD pipelines

## Installed Tools / 安装的工具

| Tool | Description |
|------|-------------|
| `loongarch64-linux-gnu-gcc` | C cross-compiler |
| `loongarch64-linux-gnu-g++` | C++ cross-compiler |
| `loongarch64-linux-gnu-ar` | Archiver |
| `loongarch64-linux-gnu-as` | Assembler |
| `loongarch64-linux-gnu-ld` | Linker |
| `loongarch64-linux-gnu-strip` | Strip tool |
| `make`, `cmake`, `ninja-build` | Build systems |

## Environment Variables / 环境变量

The following environment variables are set automatically:

| Variable | Value |
|----------|-------|
| `CROSS_COMPILE` | `loongarch64-linux-gnu-` |
| `ARCH` | `loongarch64` |
| `CC` | `loongarch64-linux-gnu-gcc` |
| `CXX` | `loongarch64-linux-gnu-g++` |
| `AR` | `loongarch64-linux-gnu-ar` |
| `AS` | `loongarch64-linux-gnu-as` |
| `LD` | `loongarch64-linux-gnu-ld` |
| `STRIP` | `loongarch64-linux-gnu-strip` |

## Usage as a GitHub Action / 作为 GitHub Action 使用

Add the following step to your GitHub Actions workflow to set up the LoongArch64 cross-compilation environment on an `ubuntu-24.04` runner:

```yaml
jobs:
  build:
    runs-on: ubuntu-24.04
    steps:
      - uses: actions/checkout@v4

      - name: Setup LoongArch64 cross-compiler
        uses: maikebing/loongarch64-cross-compile@main

      - name: Build for LoongArch64
        run: |
          loongarch64-linux-gnu-gcc -o hello hello.c
          # Or using make with CROSS_COMPILE
          make ARCH=loongarch64 CROSS_COMPILE=loongarch64-linux-gnu-
```

## Usage as a Docker Container / 作为 Docker 容器使用

### Pull and run / 拉取并运行

```bash
docker pull ghcr.io/maikebing/loongarch64-cross-compile:latest
docker run --rm -v $(pwd):/workspace -w /workspace \
    ghcr.io/maikebing/loongarch64-cross-compile:latest \
    loongarch64-linux-gnu-gcc -o hello hello.c
```

### Use as a container in GitHub Actions / 在 GitHub Actions 中作为容器使用

```yaml
jobs:
  build:
    runs-on: ubuntu-latest
    container:
      image: ghcr.io/maikebing/loongarch64-cross-compile:latest
    steps:
      - uses: actions/checkout@v4

      - name: Build for LoongArch64
        run: |
          loongarch64-linux-gnu-gcc -o hello hello.c
          file hello  # Verify: ELF 64-bit LSB executable, LoongArch
```

### Build the Docker image locally / 本地构建 Docker 镜像

```bash
docker build -t loongarch64-cross-compile .
```

## Cross-Compilation Example / 交叉编译示例

```c
// hello.c
#include <stdio.h>
int main() {
    printf("Hello from LoongArch64!\n");
    return 0;
}
```

```bash
loongarch64-linux-gnu-gcc hello.c -o hello
file hello
# hello: ELF 64-bit LSB executable, LoongArch, ...
```

## References / 参考资料

- [轻松搭建：Ubuntu系统下龙芯处理器专属交叉编译环境全攻略](https://www.oryoy.com/news/qing-song-da-jian-ubuntu-xi-tong-xia-long-xin-chu-li-qi-zhuan-shu-jiao-cha-bian-yi-huan-jing-quan-go.html)
- [Loongson Build Tools](https://github.com/loongson/build-tools)
- [LoongArch Documentation](https://loongson.github.io/LoongArch-Documentation/)
- [Ubuntu gcc-loongarch64-linux-gnu package](https://packages.ubuntu.com/noble/gcc-loongarch64-linux-gnu)

## License

MIT