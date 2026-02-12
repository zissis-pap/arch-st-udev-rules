# arch-st-udev-rules

A script to fix ST-Link and J-Link udev rules on Arch Linux by replacing the `plugdev` group with `uucp`.

## Why

On Debian-based systems, USB device access for debuggers like ST-Link and J-Link is granted via the `plugdev` group. Arch Linux does not use `plugdev` — it uses `uucp` for serial/USB device access instead. This script patches the udev rules files accordingly.

## Affected Files

The script modifies the following files in `/etc/udev/rules.d/`:

- `49-stlinkv1.rules`
- `49-stlinkv2.rules`
- `49-stlinkv2-1.rules`
- `49-stlinkv3.rules`
- `99-jlink.rules`

## Usage

```bash
sudo ./arch_st_udev_rules.sh
```

The script will:

1. Back up each rules file to `/root/udev_rules_backup_<timestamp>/`
2. Replace all occurrences of `plugdev` with `uucp`
3. Reload udev rules automatically if any files were modified

## Prerequisites

- Arch Linux (or an Arch-based distribution)
- The udev rules files must already be installed (e.g. from `stlink` or `jlink` packages)
- Your user must be a member of the `uucp` group:

```bash
sudo usermod -aG uucp $USER
```

Log out and back in for the group change to take effect.

## License

MIT
