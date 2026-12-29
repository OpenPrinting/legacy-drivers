# OpenPrinting Legacy Printer Driver Repository

In this repository we are hosting printer drivers which are not maintained any more by their original authors. This way they stay available and printers keep working to not turn into e-waste. This is an important contribution to sustainability.

If we discover in some form that a printer driver is not maintained any more by its original author, ideally they told it to us, but also in case of being abandoned and especially their web site having gone away, we add the source code of that driver to this repository, in a directory named by the driver's name. We apply the patches of the Debian package of the driver to it, as these are usually adapting the code to the current compilers and systems, fixing bugs, and sometimes even adding extra printer models.

We also support drivers which are still maintained by their original authors, if this makes it easier to integrate them into distributions or packages. For these we do not hold the source code, but only the common distribution patches and the build instructions. See the [contribution guidelines](CONTRIBUTING.md#drivers-which-are-still-maintained).

## License

All the drivers collected here are free software, but they are published under different licenses. See the license information in each driver's subdirectory.

## How to use

Free software printer drivers can be used with many different operating systems and so legacy printers which do not receive support any more by their manufacturers or by operating system publishers do not need to get thrown away. If there is a Linux/free software driver available for them, they can be continued to be used.

### Linux, Unix, *BSD, ...

These operating systems use CUPS as print environment. 

#### CUPS 2.x or older

To make the drivers in this repository work with CUPS, install your operating systems's packages of the driver needed, or if there is no such package, build the driver from this repository get a PPD file for your printer with that driver from our [printer/driver database](https://www.openprinting.org/printers/). Then you can set up a print queue.

#### CUPS 3.x or newer

CUPS 3.x does not support classic printer drivers and PPD files any more, but for using legacy printers which need drivers you use Printer Applications, software emulations of driverless IPP printers.All free/open source printer drivers available can be used with Printer Applications. If your OS distribution supports the [Snap](https://snapcraft.io/) package format, you can find all available Printer Applications in the Snap Store: [from OpenPrinting](https://snapcraft.io/publisher/openprinting) and also [LPrint](https://snapcraft.io/lprint) and [HP Printer App](https://snapcraft.io/hp-printer-app).

Want to know more details and alternatives to get them, here is more about [Printer Applications](https://openprinting.github.io/achievements/#all-free-drivers-in-a-ppd-less-world---or---all-free-drivers-in-snaps).

All the drivers here are available in the Printer Application Snaps and you can also use them with Printer Applications built from source.

### Windows

All printer drivers which can be used under Linux, especially also the ones provided in this repository can also be used under Windows, by installing Ubuntu under WSL and installing the appropriate Printer Application from the Snap Store. See these [instructions](https://openprinting.github.io/wsl-printer-app/).

### macOS

Similar to the way how it works under Windows it should also work under macOS. You install Ubuntu in a virtual machine and install the Printer Applications from the Snap Store.

## Available drivers

### c2050

Printer driver for **Lexmark 2050 Color Jetprinter**

Filter to convert a Postscript file to Lexmark 2050 format. This driver allows you to print at 300dpi in color on A4 paper.

### min12xxw

Printer driver for **(Konica) Minolta PagePro 1[234]xxW**

A printer driver for the (Konica) Minolta PagePro 1200W, 1250W, 1300W, 1350W, and 1400W.

### lx5000

Printer driver for **Lexmark 500, Z51, and Z82**

Ghostscript device (removed from Ghostscript in 9.05) generating the proprietary bitmap format of these Lexmark inkjet printers. Preserved from Ghostscript 9.04; builds against current Ghostscript with the included OpenPrinting patch.

### cp50

Printer driver for **Mitsubishi CP50 colour printer**

Ghostscript device (removed from Ghostscript in 9.23). Preserved from Ghostscript 9.22, where it builds and runs; it does not compile against current Ghostscript without changes.

### omni

Printer driver for **IBM Omni Driver Framework**

Ghostscript contrib device (removed from Ghostscript in 9.21). Preserved from Ghostscript 9.20 for reference; it does not build on 9.20 or current Ghostscript and needs the external Omni library.

### dmprt

Printer driver for **dot matrix printers (generic, uses dviprt printer definition files)**

Ghostscript device (removed from Ghostscript after 9.52). Preserved from Ghostscript 9.52; it does not compile even there, as noted in the removal commit.

### xes

Printer driver for **Xerox XES printers (2700, 3700, 4045)**

Ghostscript contrib device, no longer built by default from Ghostscript 10.08.0. Preserved from Ghostscript 10.07.1, where it builds and runs; PPDs come from Foomatic.

### oki4w

Printer driver for **Okidata OkiPage 4w, 4w+, 6w, 8w, 8z and OL400w**

Ghostscript contrib device, no longer built by default from Ghostscript 10.08.0. Preserved from Ghostscript 10.07.1, where it builds and runs; PPDs come from Foomatic.

### ln03

Printer driver for **DEC LN03, DEClaser 2100, LA50, LA70, LA75 and LA75plus**

Ghostscript contrib devices `ln03`, `dl2100`, `la50`, `la70`, `la75` and `la75plus` from one source file, no longer built by default from Ghostscript 10.08.0. Preserved from Ghostscript 10.07.1, where they build and run; PPDs come from Foomatic (no Foomatic entry for `dl2100`).

### cjet

Printer driver for **Canon CaPSL level III+ laser printers**

**Version:** 0.8.9

Filter to convert HP PCL (Printer Command Language) output to Canon CaPSL (Canon Printing Systems Language). Cjet emulates an HP LaserJet II and supports selected PCL features from later LaserJet models, including downloadable fonts and PCL raster compression modes 1, 2, and 3.

The driver requires a Canon laser printer supporting CaPSL level III or higher.

### m2300w

Printer driver for **Konica Minolta magicolor 2300W and 2400W**

A legacy Linux printer driver for the Konica Minolta magicolor 2300W and 2400W color laser printers. The driver is intended to be used with Foomatic and supports printing through CUPS.

### lbp660

Printer driver for **Canon LBP-660 and LBP-460**

**Version:** 0.3.1

Driver for these Canon GDI laser printers, which talks to the printer directly over the parallel port. Preserved from the original release, taken from the Wayback Machine; `lbp660.c` and `lbp460.c` compile with current gcc, untested on hardware.

### c2070

Printer driver for **Lexmark 2070 Color Jetprinter**

**Version:** 0.99

Filter to convert Ghostscript `bitcmyk` output to the Lexmark 2070 format, printing in CMYK at 300 dpi. Preserved from the original release, taken from the Wayback Machine; compiles with current gcc, untested on hardware.

### ml85p

Printer driver for **Samsung ML-85G**

**Version:** 0.2.0

Driver for this Samsung GDI laser printer, which talks to the printer directly over the parallel port. Preserved from the original release, taken from the Wayback Machine; the driver does not compile with current gcc without changes.

### lpstyl

Printer driver for **Apple StyleWriter and Color StyleWriter**

**Version:** 0.9.9

Driver for Apple StyleWriter printers (StyleWriter I, II, III, 1200 and Color StyleWriter 1500, 2200, 2400, 2500), with optional AppleTalk support. Preserved from the original release, taken from the Wayback Machine; it does not compile with current gcc without changes.

### hplip

Patches and build instructions for **HPLIP, HP's driver package for its printers, multi-function devices and scanners**

**Version:** 3.26.10

HPLIP is still maintained by HP, so its source code is not included here. This entry holds the common patch set of the distributions, based on Debian's, and a script which prepares the original source for building and removes HP's proprietary files from it.
