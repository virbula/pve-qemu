# PVE-QEMU-KVM Project Structure

This repository contains Proxmox VE's build system for creating custom QEMU packages with Proxmox-specific patches and configurations.

## Documentation

- [Understanding the Codebase](doc/code.md) - Explains what this project does and how the patches work
- [Build Instructions](doc/build.md) - Step-by-step guide for building on Debian systems

## Directory Structure

```
pve-qemu/
├── Makefile              # Main build orchestration
├── backup.txt            # Documentation for backup features
├── vma_spec.txt          # VMA (Virtual Machine Archive) format specification
├── debian/               # Debian packaging files
│   ├── control           # Package metadata and dependencies
│   ├── rules             # Build rules for dpkg-buildpackage
│   ├── changelog         # Version history
│   ├── copyright         # License information
│   ├── patches/          # Proxmox patches for QEMU
│   │   ├── pve/          # Core Proxmox patches (47 patches)
│   │   ├── extra/        # Additional fixes and improvements (11 patches)
│   │   ├── bitmap-mirror/# Bitmap mirror feature patches (6 patches)
│   │   └── series        # Patch application order
│   └── source/           # Debian source package configuration
└── qemu/                 # QEMU source code (git submodule - currently empty)
```

## Key Components

### Makefile
The main build script that:
- Initializes git submodules
- Prepares the build directory
- Invokes Debian packaging tools
- Handles firmware and BIOS file management

### debian/control
Defines:
- Build dependencies (30+ development libraries)
- Runtime dependencies
- Package metadata
- Conflicts with standard QEMU packages

### debian/patches/
Contains 64 patches organized into categories:
- **pve/** - Core Proxmox functionality (backup, savevm-async, balloon improvements)
- **extra/** - Bug fixes and hardware support improvements
- **bitmap-mirror/** - Incremental backup support via dirty bitmaps

### qemu/ (Submodule)
Empty by default. Must be initialized with:
```bash
git submodule update --init --recursive
```
This fetches the upstream QEMU source code that patches are applied against.

## File Types

| Extension | Purpose |
|-----------|---------|
| `.patch` | Source code patches for QEMU |
| `.pl` | Perl scripts for parsing CPU flags and machine types |
| `.fd` | OVMF firmware files for UEFI boot |
| `.bmp` | Logo bitmap for boot splash |

## Important Files

- `debian/kvm-ifup` / `debian/kvm-ifdown` - Network interface scripts
- `debian/parse-cpu-flags.pl` - CPU feature detection
- `debian/parse-machines.pl` - Virtual machine type parsing
- `debian/OVMF_*.fd` - UEFI firmware binaries
