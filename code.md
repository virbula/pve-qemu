# Understanding the PVE-QEMU-KVM Codebase

## What This Project Does

This project creates a customized version of QEMU specifically for Proxmox VE (Virtual Environment). QEMU is the core virtualization engine that allows Proxmox to run virtual machines.

## Why Proxmox Maintains Custom QEMU

Proxmox adds features not found in upstream QEMU:

### 1. Proxmox Backup Integration
Patches 0027-0032 and 0039-0046 add support for:
- **VMA format** - Proxmox's native backup format
- **PBS (Proxmox Backup Server)** - Enterprise backup solution integration
- **Backup fleecing** - Copy-on-write backup without stopping VMs
- **Backup access API** - Programmatic backup management

### 2. Savevm-Async
Patches 0016-0018 implement asynchronous VM state snapshots:
- Background state saving without blocking VM operation
- Improved snapshot performance for large VMs
- Custom I/O channel implementation

### 3. Enhanced Monitoring
Patches 0013-0015 improve:
- Balloon driver memory reporting
- Machine type queries
- SPICE display information

### 4. Block Device Improvements
Multiple patches enhance storage:
- **Zeroinit driver** (0019) - Efficient sparse disk creation
- **Alloc-track driver** (0038) - Track disk allocations for backup
- **RBD/Ceph improvements** (0006) - Better Ceph storage integration
- **GlusterFS enhancements** (0005, 0007) - Distributed storage support

### 5. Migration Enhancements
Patches 0034-0035 add:
- Dirty bitmap migration between hosts
- Incremental backup state preservation during live migration

## Patch Categories Explained

### PVE Patches (debian/patches/pve/)
Core Proxmox functionality - these are essential for Proxmox VE operation.

| Patch Range | Feature Area |
|-------------|--------------|
| 0001-0006 | Configuration defaults |
| 0007-0012 | qemu-img enhancements |
| 0013-0015 | Monitoring improvements |
| 0016-0018 | Savevm-async |
| 0019-0025 | Block drivers and config |
| 0026-0032 | Backup system (VMA, PBS) |
| 0033-0040 | Misc improvements |
| 0041-0047 | Backup access API |

### Extra Patches (debian/patches/extra/)
Bug fixes and hardware compatibility:
- QMP race condition fix
- IDE deadlock prevention
- TCG ARM fixes
- VFIO/IGD GPU passthrough improvements
- SCSI deadlock fixes
- io_uring improvements

### Bitmap-Mirror Patches (debian/patches/bitmap-mirror/)
Enable incremental backups using dirty block tracking:
- Track which blocks changed since last backup
- Only backup modified blocks
- Significant backup time/space reduction

## How Patches Are Applied

1. The `series` file lists patches in order
2. During build, `quilt` applies patches sequentially
3. Conflicts are resolved per Proxmox's testing

## Key Code Concepts

### QMP (QEMU Machine Protocol)
JSON-based protocol for VM management. Many patches extend QMP commands:
- `query-balloon` - Memory statistics
- `query-machines` - Available VM types
- `backup-*` - Backup operations

### Block Drivers
QEMU's storage abstraction. Proxmox adds:
- `backup-dump` - Write backup data
- `pbs` - Proxmox Backup Server access
- `zeroinit` - Sparse disk initialization
- `alloc-track` - Allocation tracking

### QAPI (QEMU API)
Schema-driven API generation. Patches modify:
- Command definitions
- Data structures
- Event notifications
