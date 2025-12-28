FROM debian:bookworm

ENV DEBIAN_FRONTEND=noninteractive

RUN apt-get update && apt-get install -y \
    build-essential \
    git \
    devscripts \
    quilt \
    debhelper \
    check \
    libacl1-dev \
    libaio-dev \
    libattr1-dev \
    libcap-ng-dev \
    libcurl4-gnutls-dev \
    libepoxy-dev \
    libfdt-dev \
    libfuse3-dev \
    libgbm-dev \
    libgnutls28-dev \
    libiscsi-dev \
    libjpeg-dev \
    libjson-perl \
    libnuma-dev \
    libpci-dev \
    libpixman-1-dev \
    librbd-dev \
    libsdl1.2-dev \
    libseccomp-dev \
    libslirp-dev \
    libspice-protocol-dev \
    libspice-server-dev \
    libsystemd-dev \
    liburing-dev \
    libusb-1.0-0-dev \
    libusbredirparser-dev \
    libvirglrenderer-dev \
    libzstd-dev \
    meson \
    python3-minimal \
    python3-sphinx \
    python3-sphinx-rtd-theme \
    python3-venv \
    uuid-dev \
    xfslibs-dev \
    wget \
    gnupg \
    lintian \
    fakeroot \
    && rm -rf /var/lib/apt/lists/*

RUN echo "deb http://download.proxmox.com/debian/pve bookworm pve-no-subscription" > /etc/apt/sources.list.d/pve.list \
    && wget -q https://enterprise.proxmox.com/debian/proxmox-release-bookworm.gpg -O /etc/apt/trusted.gpg.d/proxmox-release-bookworm.gpg \
    && apt-get update \
    && apt-get install -y libproxmox-backup-qemu0-dev \
    && rm -rf /var/lib/apt/lists/*

WORKDIR /build

ENTRYPOINT ["/bin/bash", "-c"]
CMD ["make"]
