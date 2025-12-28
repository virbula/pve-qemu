# PVE-QEMU-KVM

## Overview
This is Proxmox VE's build system for creating custom QEMU packages. It is a Debian package build project, not a runnable application.

## Purpose
- Builds `pve-qemu-kvm` Debian packages
- Applies Proxmox-specific patches to upstream QEMU
- Adds backup, migration, and monitoring features

## Project State
- Documentation-only on Replit (build requires Debian environment)
- The `qemu/` submodule is not initialized

## Documentation Files
- `README.md` - Project structure reference
- `code.md` - Codebase explanation
- `build.md` - Build instructions for Debian systems

## Not Runnable
This project cannot run on Replit because:
1. It requires Debian packaging tools (dpkg-buildpackage)
2. It needs 30+ Debian-specific development libraries
3. The QEMU submodule requires ~200MB download
4. Full builds need 20GB+ disk space
