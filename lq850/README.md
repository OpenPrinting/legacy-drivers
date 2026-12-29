# lq850: Ghostscript driver for Epson LQ850 24-pin dot-matrix printers

## A. Project overview

`lq850` is a historical Ghostscript printer driver for the **Epson LQ850** 24-pin dot-matrix printer (360 x 360 DPI) and compatible printers (such as the Canon BJ300 in LQ850 emulation, as noted in the upstream source and makefile comments).

This directory preserves the original driver implementation (`devices/gdevdm24.c`), its build-rule context (`devices/dcontrib.mak`), and the upstream `LICENSE` file from **Ghostscript 10.07.1** so that the driver remains available for reference, maintenance, and legacy printer support.

## B. Historical background

The `lq850` driver is part of Ghostscript's historical contributed printer-device collection (`devices/gdevdm24.c`, wired via `devices/dcontrib.mak` and `configure.ac`).

- Beginning with **Ghostscript 10.08.0**, contributed printer devices were no longer built by default (`--with-drivers` must be specified explicitly).
- Upstream commit `63c7dc2db` (2026-08-14) removed `lq850`, `necp6`, and several other 1980s/legacy devices from the non-autoconf makefiles, while `configure.ac` continued to list `lq850` (in `EPSON_DEVS`) and `necp6` (in `MISC_PDEVS`), and `devices/gdevdm24.c` remains present in upstream `ArtifexSoftware/ghostpdl` `master`.
- Searches of SourceForge and the Internet Archive did not establish an independent standalone upstream distribution for `lq850`; its preserved provenance is the Ghostscript source tree.

Preserving the Ghostscript 10.07.1 snapshot ensures a clean, verifiable historical baseline before the 10.08.0 build-system changes.

## C. Upstream provenance

| Field | Value |
|---|---|
| Original project | Ghostscript (`ArtifexSoftware/ghostpdl`) |
| Upstream source version | Ghostscript 10.07.1 |
| Official release archive URL | https://github.com/ArtifexSoftware/ghostpdl-downloads/releases/download/gs10071/ghostscript-10.07.1.tar.gz |
| Archive SHA-256 | `2fc74362f9be6fae1b0a65d38fdcfd4f0b518cc3b07c5581fb661eb4d2e15251` |
| Original source file path | `devices/gdevdm24.c` |
| Original copyright notice | `Copyright (C) 2001-2025 Artifex Software, Inc. All Rights Reserved.` |
| Original authors (per source & `dcontrib.mak`) | Epson LQ850 (`lq850`): Christian Felsch (`felsch@tu-harburg.d400.de`); NEC P6 (`necp6`): Andreas Schwab (`schwab@ls5.informatik.uni-dortmund.de`) |
| Upstream build-rule location | `devices/dcontrib.mak` (lines 512–527; device list comments at lines 75–76 and 79) |
| Upstream license file | `LICENSE` |

### Preserved file checksums

| Preserved path | Upstream path | SHA-256 | Comparison |
|---|---|---|---|
| `original-source/ghostscript-10.07.1/gdevdm24.c` | `devices/gdevdm24.c` | `0d1b206f774c8c07456ea77a78883e5dc11ac5b5dec0a599769defab6796ad36` | Byte-for-byte identical to Ghostscript 10.07.1 archive |
| `original-source/ghostscript-10.07.1/LICENSE` | `LICENSE` | `8ce064f423b7c24a011b6ebf9431b8bf9861a5255e47c84bfb23fc526d030a8b` | Byte-for-byte identical to Ghostscript 10.07.1 archive |
| `original-source/ghostscript-10.07.1/lq850-contrib.mak` | `devices/dcontrib.mak` (lines 512–527) | `a98c2945e4421fe49cce09f494b6c89d60c083fe70e54e398640d327bb065bed` | Extracted unchanged (LF line endings preserved) |

## D. Source layout

```text
lq850/
├── original-source/
│   └── ghostscript-10.07.1/
│       ├── gdevdm24.c         # Complete original shared 24-pin dot-matrix driver source
│       ├── LICENSE            # Original Ghostscript 10.07.1 LICENSE file
│       └── lq850-contrib.mak  # Build rules for necp6 and lq850 from devices/dcontrib.mak
└── README.md                  # Documentation, provenance, build, and test status
```

- `gdevdm24.c`: Preserved untouched so the original driver behavior and copyright headers remain intact.
- `LICENSE`: Preserved untouched from the root of the Ghostscript 10.07.1 distribution.
- `lq850-contrib.mak`: Preserved excerpt of `devices/dcontrib.mak` (lines 512–527) containing the `dm24_` object definition and both the `necp6.dev` and `lq850.dev` rules.

## E. Shared implementation

`devices/gdevdm24.c` implements **two** Ghostscript printer devices that share the same core 24-pin dot-matrix rendering routines (`dot24_print_page()`, `dot24_output_run()`, and `dot24_improve_bitmap()`):

- `lq850` (`gs_lq850_device`, `lq850_print_page`) — Epson LQ850 (and Canon BJ300 in LQ850 emulation)
- `necp6` (`gs_necp6_device`, `necp6_print_page`) — NEC P6/P6+/P60

Both devices are defined in `gdevdm24.c` and share the `dm24_` object rule in `devices/dcontrib.mak`. Preserving the complete original `gdevdm24.c` file rather than extracting only `lq850`-specific lines avoids altering the historical source and retains the full shared context.

## F. License

In Ghostscript 10.07.1, `devices/gdevdm24.c` carries the Artifex Software copyright header (`Copyright (C) 2001-2025 Artifex Software, Inc.`) and states that it is distributed under the terms of the `LICENSE` file in the distribution.

The preserved `LICENSE` file specifies the **GNU Affero General Public License, version 3 or later** (`AGPL-3.0-or-later`), along with the standard Ghostscript distribution notices. Both `gdevdm24.c` and `LICENSE` are preserved verbatim.

## G. Build instructions

`lq850` is built as part of the Ghostscript 10.07.1 source tree using Autoconf and GNU Make on a POSIX/Linux environment with a C compiler (such as GCC) and standard build tools (`make`, `tar`, `sha256sum`).

All options below were verified against `configure.ac` in Ghostscript 10.07.1 (`pdfwrite` is included so minimal builds link `bin/gs`):

```sh
wget https://github.com/ArtifexSoftware/ghostpdl-downloads/releases/download/gs10071/ghostscript-10.07.1.tar.gz
sha256sum ghostscript-10.07.1.tar.gz
# Expected: 2fc74362f9be6fae1b0a65d38fdcfd4f0b518cc3b07c5581fb661eb4d2e15251

tar xzf ghostscript-10.07.1.tar.gz
cd ghostscript-10.07.1

./configure \
  --without-x \
  --disable-cups \
  --disable-gtk \
  --disable-fontconfig \
  --disable-dbus \
  --without-libidn \
  --without-libpaper \
  --without-tesseract \
  --with-drivers=lq850,necp6,pdfwrite

make -j2
```

To verify device registration and generate test output:

```sh
bin/gs -h

bin/gs -q \
  -dSAFER \
  -dBATCH \
  -dNOPAUSE \
  -sPAPERSIZE=a4 \
  -sDEVICE=lq850 \
  -sOutputFile=lq850-test.prn \
  examples/tiger.eps

file lq850-test.prn
od -An -tx1 -N24 lq850-test.prn
```

### Dependencies and limitations

- Requires a POSIX build environment (`sh`, `make`, C compiler such as `gcc` or `clang`).
- `lq850` and `necp6` compile into the `gs` binary; no standalone Makefile outside Ghostscript is provided by upstream.

## H. Testing

### Verified checks

- **Source archive verification:** Downloaded `ghostscript-10.07.1.tar.gz` and verified SHA-256 `2fc74362f9be6fae1b0a65d38fdcfd4f0b518cc3b07c5581fb661eb4d2e15251`.
- **Source preservation verification:** Verified byte-for-byte identity of `gdevdm24.c` and `LICENSE`, and verified `lq850-contrib.mak` against `devices/dcontrib.mak` lines 512–527.
- **Build configuration verification:** Verified in `configure.ac` that all documented `./configure` flags and `--with-drivers=lq850,necp6,pdfwrite` are supported in Ghostscript 10.07.1.

### Not tested in this environment

The preservation environment was Windows without a POSIX/GCC/Make toolchain or WSL, so the following steps were **not** executed:

- Compilation (`./configure` and `make -j2`) of `lq850` or `necp6`
- Device-registration check (`bin/gs -h`)
- Output-generation test (`lq850-test.prn`)
- Generated output inspection (`file` / `od`)

## I. Hardware compatibility

No physical **Epson LQ850** printer (or compatible 24-pin hardware) was available for testing. Physical printing output has **not** been verified.

## J. Preservation status

| Milestone | Status |
|---|---|
| Preserved source (`gdevdm24.c`, `LICENSE`, `lq850-contrib.mak`) | **COMPLETED** (checksums and byte-for-byte match verified) |
| Compilation (`lq850`, `necp6`) | **NOT TESTED** (no POSIX/GCC/Make toolchain in preservation environment) |
| Output generation (`lq850-test.prn`) | **NOT TESTED** |
| Verified physical printing | **NOT TESTED** (no Epson LQ850 hardware available) |
