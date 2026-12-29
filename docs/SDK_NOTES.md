# SDK / Toolchain notes

## Downloaded
- `sdk/kreatv-kit-oss_4.2_st40.tgz` (281 MB) — KreaTV 4.2 ST40 OSSK (SourceForge Arris VIP19x0).
- Extracted: `sdk/kreatv-kit-oss_4.2_st40/` (makesystem, dist, bootimage, base, platform, toolchain tarballs).
- Toolchain extracted: `sdk/toolchain/st40/2.1.2.1/` (sh4-motorola-linux-uclibc-gcc 4.3.4, binutils, uClibc sysroot). 32-bit x86 binaries (runs on this host; lib32 present).

## Version note
- Habr article mentions `toolchain_st40_2.5.0.tar.bz2` / GCC 4.6.3 inside `kreatv-kit-oss_4.2_st40.tgz`.
- The SourceForge 4.2 OSSK actually bundles `toolchain_st40_2.1.2.1.tar.bz2` (GCC 4.3.4). Same target (SH4/ST40 uClibc). If exact 2.5.0 is needed, check other KreaTV kit versions on SourceForge or community mirrors.

## Quick smoke test
`file sdk/toolchain/st40/2.1.2.1/bin/sh4-motorola-linux-uclibc-gcc` => i386 ELF, dynamically linked (ldd resolves on this system).
