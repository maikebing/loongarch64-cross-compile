FROM debian:trixie-slim

ENV DEBIAN_FRONTEND=noninteractive

# Install LoongArch64 cross-compilation toolchain and common build tools
# gcc-loongarch64-linux-gnu is available in Debian trixie (stable apt)
RUN apt-get update && \
    apt-get install -y --no-install-recommends \
        gcc-loongarch64-linux-gnu \
        g++-loongarch64-linux-gnu \
        binutils-loongarch64-linux-gnu \
        make \
        cmake \
        ninja-build \
        git \
        curl \
        wget \
        ca-certificates \
        pkg-config \
        file \
        build-essential \
    && rm -rf /var/lib/apt/lists/*

# Set cross-compilation environment variables
ENV CROSS_COMPILE=loongarch64-linux-gnu-
ENV ARCH=loongarch64
ENV CC=loongarch64-linux-gnu-gcc
ENV CXX=loongarch64-linux-gnu-g++
ENV AR=loongarch64-linux-gnu-ar
ENV AS=loongarch64-linux-gnu-as
ENV LD=loongarch64-linux-gnu-ld
ENV STRIP=loongarch64-linux-gnu-strip

LABEL org.opencontainers.image.title="LoongArch64 Cross-Compilation Environment"
LABEL org.opencontainers.image.description="Debian trixie based Docker image for cross-compiling to LoongArch64 (Loongson) processors"
LABEL org.opencontainers.image.source="https://github.com/maikebing/loongarch64-cross-compile"
LABEL org.opencontainers.image.licenses="MIT"
