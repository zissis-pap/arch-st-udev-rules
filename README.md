# arch-st-udev-rules

[![License: GPL-3.0](https://img.shields.io/badge/License-GPL--3.0-blue.svg)](https://www.gnu.org/licenses/gpl-3.0)
[![Arch Linux](https://img.shields.io/badge/Arch_Linux-1793D1?logo=archlinux&logoColor=white)](https://archlinux.org)
[![Shell Script](https://img.shields.io/badge/Shell_Script-Bash-green?logo=gnu-bash&logoColor=white)](https://www.gnu.org/software/bash/)
[![GitHub](https://img.shields.io/github/stars/zissis/arch-st-udev-rules?style=social)](https://github.com/zissis/arch-st-udev-rules)

A script to fix [ST-Link](https://www.st.com/en/development-tools/st-link-v2.html) and [J-Link](https://www.segger.com/products/debug-probes/j-link/) udev rules on Arch Linux by replacing the `plugdev` group with `uucp`.

## Why

On Debian-based systems, USB device access for debuggers like ST-Link and J-Link is granted via the `plugdev` group. Arch Linux does not use `plugdev` — it uses [`uucp`](https://wiki.archlinux.org/title/Users_and_groups#Pre-systemd_groups) for serial/USB device access instead. This script patches the udev rules files accordingly.

## Affected Files

The script modifies the following files in `/etc/udev/rules.d/`:

- `49-stlinkv1.rules`
- `49-stlinkv2.rules`
- `49-stlinkv2-1.rules`
- `49-stlinkv3.rules`
- `99-jlink.rules`

## Usage

```bash
git clone https://github.com/zissis/arch-st-udev-rules.git
cd arch-st-udev-rules
sudo ./arch_st_udev_rules.sh
```

The script will:

1. Back up each rules file to `/root/udev_rules_backup_<timestamp>/`
2. Replace all occurrences of `plugdev` with `uucp`
3. Reload [udev](https://wiki.archlinux.org/title/Udev) rules automatically if any files were modified

## Prerequisites

- [Arch Linux](https://archlinux.org) (or an Arch-based distribution)
- The udev rules files must already be installed (e.g. from [`stlink`](https://archlinux.org/packages/extra/x86_64/stlink/) or [`jlink`](https://aur.archlinux.org/packages/jlink) packages)
- Your user must be a member of the `uucp` group:

```bash
sudo usermod -aG uucp $USER
```

Log out and back in for the group change to take effect.

## Author

**Zissis Papadopoulos** — [zissis.papadopoulos@gmail.com](mailto:zissis.papadopoulos@gmail.com)

## License

This project is licensed under the [GNU General Public License v3.0](LICENSE).
