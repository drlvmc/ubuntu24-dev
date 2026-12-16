FROM ubuntu:24.04 AS base
RUN rm -f /etc/apt/sources.list.d/ubuntu.sources && \
    cat <<'EOF' > /etc/apt/sources.list.d/ubuntu.sources
Types: deb
URIs: http://mirrors.tuna.tsinghua.edu.cn/ubuntu
Suites: noble noble-updates noble-backports
Components: main restricted universe multiverse
Signed-By: /usr/share/keyrings/ubuntu-archive-keyring.gpg

Types: deb
URIs: http://mirrors.tuna.tsinghua.edu.cn/ubuntu
Suites: noble-security
Components: main restricted universe multiverse
Signed-By: /usr/share/keyrings/ubuntu-archive-keyring.gpg
EOF

RUN apt-get update && apt-get install -y --no-install-recommends \
    ca-certificates build-essential cmake ninja-build git python3 python3-pip \
    gcc-arm-none-eabi gcc-arm-linux-gnueabihf \
    && rm -rf /var/lib/apt/lists/*

FROM base AS luckfox

RUN apt-get update && apt-get install -y --no-install-recommends \
    git ssh make gcc gcc-multilib g++-multilib module-assistant expect g++ gawk \
    texinfo libssl-dev bison flex fakeroot cmake unzip gperf \
    autoconf device-tree-compiler libncurses5-dev pkg-config bc \
    python-is-python3 passwd openssl openssh-server \
    openssh-client vim file cpio rsync curl \
    && rm -rf /var/lib/apt/lists/* \
    && git clone --recursive https://gitee.com/LuckfoxTECH/luckfox-pico.git