# hplip: HP Linux Imaging and Printing

HPLIP is HP's driver package for its printers, multi-function devices and
scanners. HP still maintains it and publishes regular releases, so this
directory does **not** contain a copy of the source code. It contains the
patches which distributions need to build and ship HPLIP, and the
instructions to use them.

## Why HPLIP is in this repository

HPLIP is not an abandoned driver, but the original source is hard to use as
it is:

- Distributions carry a large set of patches to make it build and work on
  current systems. Upstream development is closed, and bug reports and patches
  sent to HP usually do not get an answer. Debian, Ubuntu and Fedora therefore
  maintain mostly the same patches, in cooperation.
- The source tarball is described as free software, but also contains
  proprietary and prebuilt binaries, which have to be removed (see
  [Files to remove](#files-to-remove)).

This directory is the common place for this patch set, so that distributions
and the
[HPLIP Printer Application](https://github.com/OpenPrinting/hplip-printer-app)
can all take it from here.

## Upstream source

| Field | Value |
|---|---|
| Version | 3.26.10 |
| Project page | https://developers.hp.com/hp-linux-imaging-and-printing |
| Download | https://sourceforge.net/projects/hplip/files/hplip/3.26.10/hplip-3.26.10.tar.gz/download |
| SHA256 | `55ddf24e22d3050bbbfd95ffd797c20f83d6e962bb40157b3e07a35d9e5eec45` |
| Upstream status | Maintained by HP, closed development |
| License | GPL-2.0-or-later, MIT and BSD, see `COPYING` in the source and the header of each file |

Do not use older versions. HP fixed security problems in
[3.26.6](https://support.hp.com/us-en/document/ish_15646959-15646984-16/hpsbpi04151)
and
[3.26.10](https://support.hp.com/us-en/document/ish_16099032-16099060-16/hpsbpi04172).

## Files to remove

These files are in HP's tarball and must not be shipped, and must not be added
to this repository:

| Files | Reason |
|---|---|
| `prnt/plugins/*.so` | Libraries of HP's proprietary plugin |
| `prnt/hpcups/libImageProcessor-*.so` | Closed-source library, x86 only. Patch 0028 removes its use |
| `locatedriver` | Prebuilt x86_64 program. Its source is `FindPPD.cpp` |

HPLIP works without them. `prepare-source.sh` removes them and stops if it
finds any other compiled file, which can happen with a new HPLIP version.

A few HP devices need the proprietary plugin. Users have to download it from HP
and accept its license, for example with `hp-plugin`. It must not be
distributed with HPLIP.

## Directory layout

```
hplip/
├── patches/
│   ├── debian/         # 77 patches, unchanged from Debian
│   ├── openprinting/   # 7 Debian patches, updated for 3.26.10
│   └── series          # patch order
├── prepare-source.sh   # removes the binaries and applies the patches
└── README.md
```

## Patches

The patches come from the
[Debian package](https://salsa.debian.org/printing-team/hplip.v2) of HPLIP
3.26.4, commit `97f3fc8ebd666d61a0d692da476892a7132b01c4`. The header of each
patch names its author and origin. Many of them come from Fedora and Ubuntu.
They are under the same license as the files which they change.

All patches in `patches/series` have to be applied, in that order. Some build
on earlier ones.

### Patches updated for 3.26.10

| Patch | Change |
|---|---|
| 0017 | Dropped the `pcardext.c` part, upstream now supports Python 3 there |
| 0021 | Adapted to changes in `Makefile.am` |
| 0028 | Adapted to changes in `Makefile.am` |
| 0042 | Regenerated. Upstream changed the `pstotiff` script which this patch replaces |
| 0050 | Dropped the `HPCupsFilter.cpp` part, fixed upstream. Adapted the `SystemServices.cpp` part |
| 0069 | Dropped the parts for `hppsfilter.c` and `http.c`, fixed upstream. Adapted the `jd.c` part |
| 0081 (`take-care-of-implicit-declaration-of-functions`) | Dropped the `hpaio.c` part, fixed upstream. Adapted the `sclpml.c` part |

### Debian patches not needed any more

| Patch | Reason |
|---|---|
| 0019 | `base/pkit.py` was removed upstream |
| 0073 | Upstream restores `CFLAGS` after the Python check |
| 0077 | Replaced by upstream's `allocPrinterBuffer()` |
| 0082 | Fixed upstream |
| 0085 | The PolicyKit files were removed upstream |
| 0086 | Fixed upstream |

## How to build

### Requirements

A C and C++ compiler, `make`, `patch`, autoconf, automake, libtool, pkg-config,
Python 3, and the development files of CUPS, libjpeg, libusb 1.0, OpenSSL,
Net-SNMP, D-Bus, Avahi (including avahi-core) and Python 3. Scanning also needs
the development files of SANE.

### 1. Get and prepare the source

Run this in the `hplip` directory of this repository:

```sh
curl -L -o hplip-3.26.10.tar.gz \
    https://sourceforge.net/projects/hplip/files/hplip/3.26.10/hplip-3.26.10.tar.gz/download
echo "55ddf24e22d3050bbbfd95ffd797c20f83d6e962bb40157b3e07a35d9e5eec45  hplip-3.26.10.tar.gz" | sha256sum -c -
tar xzf hplip-3.26.10.tar.gz
./prepare-source.sh hplip-3.26.10
cd hplip-3.26.10
```

### 2. Recreate the build system

The patches change `configure.in` and `Makefile.am`:

```sh
touch NEWS README AUTHORS ChangeLog INSTALL
autoreconf --force --install
```

### 3. Configure

This builds printing, scanning and fax, without the graphical tools:

```sh
./configure \
    --prefix=/usr \
    --sysconfdir=/etc \
    --localstatedir=/var \
    --with-hpppddir=/usr/share/ppd/hplip/HP \
    --enable-hpcups-install \
    --enable-cups-ppd-install \
    --disable-cups-drv-install \
    --disable-foomatic-ppd-install \
    --disable-foomatic-drv-install \
    --disable-foomatic-rip-hplip-install \
    --disable-imageProcessor-build \
    --enable-network-build \
    --enable-scan-build \
    --enable-fax-build \
    --disable-gui-build \
    --disable-qt3 \
    --disable-qt4 \
    --disable-qt5 \
    PYTHON=python3
```

`--disable-imageProcessor-build` is required, as it leaves out HP's
closed-source library. Add `--libdir=/usr/lib64` on distributions which use
that directory. For printing only, use `--disable-scan-build` and
`--disable-fax-build`.

A message like ``test: syntax error: `-c' unexpected`` comes from HP's
`configure.in` and does not stop the build.

### 4. Build and install

The build expects compressed PPD and data files:

```sh
find . -name '*.ppd' -exec gzip -nf {} +
find data -regextype posix-extended -regex '.*\.(ldl|pcl|ps|pdf)' -exec gzip -nf {} +
make
make install DESTDIR=/path/to/package
```

`make install` does not install the PostScript PPD files. If you need them,
copy `prnt/ps/*.ppd.gz` to `/usr/share/ppd/hplip/HP/`.

## Build status

| System | Architecture | Parts | Result |
|---|---|---|---|
| Ubuntu 24.04, GCC 13.3 | amd64 | Printing, scanning, fax | Builds |
| Fedora 45, GCC 16.2 | arm64 | Printing, scanning, fax | Builds. Test pages complete with a PCL, a PostScript and an inkjet driver |

The test pages were sent to a simulated network printer. No HP hardware was
available for testing. Scanning, fax, USB, the graphical tools and the
proprietary plugin have not been tested.

## Updating to a new HPLIP version

1. Update the version, download link and checksum in this file.
2. Run `prepare-source.sh` on the new source. It stops at the first patch which
   does not apply, or if there are new compiled files.
3. If upstream has fixed the problem, remove the patch and its line in
   `patches/series`, and note the reason in this file.
4. If the patch is still needed, update it. Move it from `patches/debian` to
   `patches/openprinting` and change its line in `patches/series`.
5. Check the source for new proprietary files which are not compiled programs,
   such as non-free PPD files or ICC profiles.
6. Build and test it, and update the build status.
