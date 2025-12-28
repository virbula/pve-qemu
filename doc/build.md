# Building PVE-QEMU-KVM on Debian

This guide explains how to build the pve-qemu-kvm package on a proper Debian-based system.

## Prerequisites

### Supported Build Environment
- Debian 12 (Bookworm) or newer
- Ubuntu 22.04 LTS or newer
- Proxmox VE 8.x build environment (recommended)

### System Requirements
- At least 8GB RAM (16GB recommended)
- 20GB+ free disk space
- Multi-core CPU (build is parallelized)

## Step 1: Install Build Dependencies

```bash
sudo apt update
sudo apt install -y build-essential git devscripts quilt

sudo apt build-dep -y qemu

sudo apt install -y \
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
    xfslibs-dev
```

### Proxmox-Specific Dependency
The package requires `libproxmox-backup-qemu0-dev`. On non-Proxmox systems, you'll need to:

1. Add Proxmox repository:
```bash
echo "deb http://download.proxmox.com/debian/pve bookworm pve-no-subscription" | \
    sudo tee /etc/apt/sources.list.d/pve.list

wget https://enterprise.proxmox.com/debian/proxmox-release-bookworm.gpg -O /etc/apt/trusted.gpg.d/proxmox-release-bookworm.gpg

sudo apt update
sudo apt install libproxmox-backup-qemu0-dev
```

2. Or build without PBS support (requires patch modifications)

## Step 2: Clone Repository

```bash
git clone https://git.proxmox.com/git/pve-qemu.git
cd pve-qemu
```

## Step 3: Initialize Submodules

```bash
git submodule update --init --recursive
cd qemu
meson subprojects download
cd ..
```

This downloads the QEMU source code (~200MB).

## Step 4: Build the Package

### Full Build
```bash
make
```

This will:
1. Create a build directory with patched QEMU source
2. Run `dpkg-buildpackage` to compile and package
3. Run `lintian` to verify package quality
4. Produce `.deb` files in the parent directory

### Build Output
```
pve-qemu-kvm_<version>_amd64.deb        # Main package
pve-qemu-kvm-dbgsym_<version>_amd64.deb # Debug symbols
```

## Step 5: Install (Optional)

```bash
sudo make dinstall
```

Or manually:
```bash
sudo dpkg -i pve-qemu-kvm_*.deb
```

## Build Targets

| Target | Description |
|--------|-------------|
| `make` | Build .deb packages |
| `make deb` | Same as above |
| `make dsc` | Build source package only |
| `make sbuild` | Build using sbuild (chroot) |
| `make clean` | Remove build artifacts |
| `make distclean` | Full cleanup |
| `make upload` | Upload to Proxmox repo (maintainers only) |

## Troubleshooting

### "qemu/build/config.status exists"
The qemu submodule was used for a previous build:
```bash
cd qemu
make distclean
cd ..
make
```

### Missing Dependencies
```bash
sudo apt build-dep ./
```

### Out of Memory
Limit parallel jobs:
```bash
DEB_BUILD_OPTIONS="parallel=2" make
```

### Build Takes Too Long
QEMU is large. Expect 30-60 minutes on modern hardware.

## Cross-Building

For ARM64 packages on x86:
```bash
sudo apt install gcc-aarch64-linux-gnu
dpkg-buildpackage -aarm64
```

## Development Workflow

### Modify a Patch
```bash
cd pve-qemu-kvm-*/
quilt push -a          # Apply all patches
quilt push <patch>     # Or apply up to specific patch
# Make changes
quilt refresh          # Update patch
quilt pop -a           # Unapply all
```

### Add a New Patch
```bash
quilt new my-fix.patch
quilt add <file>       # Track file for changes
# Edit file
quilt refresh
# Add to debian/patches/series
```

## Why This Won't Work on Replit

This build system requires:
1. **Debian packaging tools** (`dpkg-buildpackage`, `debhelper`, `quilt`) - not available on NixOS
2. **Extensive system libraries** - Debian-specific package names
3. **Large disk space** - QEMU source + build artifacts exceed typical limits
4. **Full compilation toolchain** - Cross-compilation setup for multiple architectures

For development/testing, use a Debian VM or container.
