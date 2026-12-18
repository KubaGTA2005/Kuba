# PHOENIX Linux Desktop 0.1 Alpha

Experimental Debian 13 (trixie) XFCE live ISO project. Intended aesthetic: Windows 2000, but **the classic theme is not yet implemented**. This is a build skeleton, not a verified release.

## Build

On Debian 13 (or a compatible Linux host with live-build and debootstrap):

```sh
sudo apt update
sudo apt install live-build debootstrap xorriso squashfs-tools
bash build.sh
```

GitHub Actions also includes a manual build workflow. The first run may fail because of runner disk capacity or Debian package/configuration differences; inspect logs and iterate. No installer is included; live ISO only.

## Roadmap

- Verify live ISO boots in QEMU
- Add Windows 2000-inspired GTK/XFWM themes and XFCE panel configuration
- Add branded artwork and welcome app
- Add installer after testing
