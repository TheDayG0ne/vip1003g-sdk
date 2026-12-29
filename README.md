# VIP1003G SDK (Motorola/Arris VIP1003G, STi7105 / ST40)

Collected SDK/toolchain materials for building software for **Motorola/Arris VIP1003G** (IPTV STB, SoC STi7105, CPU ST40/SH-4, 256MB RAM).

> Status: research/build workspace. For firmware source see the companion repo `vip1003g-firmware`.

## What's inside

- `toolchain/toolchain_st40_2.1.2.1.tar.bz2` — SH4/ST40 cross-toolchain (GCC 4.3.4, uClibc, binutils) from KreaTV 4.2 OSSK. Target: `sh4-motorola-linux-uclibc-*`.
- `docs/` — KreaTV OSSK READMEs, STi7105 datasheet, SDK notes.
- `scripts/download-ossk.sh` — downloads the full KreaTV 4.2 ST40 OSSK from Arris SourceForge.
- `scripts/extract.sh` — extracts OSSK + toolchain into `./work/`.

## Quick start

```bash
# 1) get full OSSK (big, ~281MB)
./scripts/download-ossk.sh

# 2) extract
./scripts/extract.sh

# 3) use toolchain
export PATH="$PWD/work/toolchain/st40/2.1.2.1/bin:$PATH"
sh4-motorola-linux-uclibc-gcc --version
```

## Toolchain (from KreaTV 4.2 OSSK)

- `sh4-motorola-linux-uclibc-gcc` (GCC 4.3.4)
- Sysroot: `work/toolchain/st40/2.1.2.1/sh4-motorola-linux-uclibc/sys-root/`
- Binaries are 32-bit i386 ELF (need 32-bit runtime on x86_64 host).

## Notes

- Habr reference (VIP1003G bring-up): https://habr.com/ru/articles/1098346/ (mentions toolchain_st40_2.5.0/GCC 4.6.3; this OSSK bundles 2.1.2.1/GCC 4.3.4 — same target).
- Official OSSK source: https://sourceforge.net/projects/vip19x0.arris/files/ST40/
- Bootloader OSSK: https://sourceforge.net/projects/vip19x0.arris/files/KreaTV%203.x%20Bootloader/

## License

See `docs/GPLv2.txt`, `docs/LGPLv21.txt` and component licenses inside the OSSK.
