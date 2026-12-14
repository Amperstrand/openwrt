# NR7102 development overlay

Files for a Zyxel NR7102 development image that are not part of the
device support. This directory is not meant for upstream.

- `etc/init.d/zyrecovery` starts a vendor user-space helper, but only on
  an image whose "Kernel" partition is writable.
- `etc/uci-defaults/99_nr7102_br1` renames the LAN bridge to `br1`, the
  interface name the helper looks for.

## Vendor files

The helper is not in this repository. The maintainer takes the files
below from their own device and places them at the listed paths inside
`overlay-nr7102-bin/` in the build tree root. That directory is
gitignored; vendor binaries are never committed.

| Path in `overlay-nr7102-bin/` | File |
| --- | --- |
| `usr/sbin/zyMultiboot` | vendor helper |
| `usr/sbin/zyledctl`, `bin/zyledctl` | vendor LED control helper |
| `lib/ld-uClibc-0.9.33.2.so` (with `ld-uClibc.so.0` link) | C library loader |
| `usr/lib/nr7102-vendor/libuClibc-0.9.33.2.so` (with `libc.so.0` link) | C library |
| `usr/lib/nr7102-vendor/libdl-0.9.33.2.so`, `libm-0.9.33.2.so`, `libpthread-0.9.33.2.so`, `librt-0.9.33.2.so` (with `.so.0` links) | C library add-ons |
| `usr/lib/nr7102-vendor/libgcc_s.so.1` | GCC runtime |
| `usr/lib/nr7102-vendor/libssl.so.1.0.0`, `libcrypto.so.1.0.0` | OpenSSL 1.0.0 |
| `usr/lib/nr7102-vendor/libzyutil.so`, `libzlog.so`, `libzos.so` | vendor support libraries |
| `usr/lib/nr7102-vendor/libjson-c.so.2.0.1` (with `libjson-c.so.2` link) | json-c |

The vendor programs bring their own C library and runtime. Only the
loader stays in `lib/`, because its path is compiled into the vendor
programs. Everything else lives in `usr/lib/nr7102-vendor/` and is
handed to the helper through `LD_LIBRARY_PATH`, so it never replaces a
library of the image itself. Placing the vendor `libgcc_s.so.1` in
`lib/` would shadow the one every program of the image loads, and with
it pull a second C library into each of them.

## Building with the overlay

Run `./overlay-nr7102-dev/assemble.sh` from the build tree root. It
merges both directories into `overlay-nr7102-root/` (gitignored) and
points the build tree's `files` symlink at it, which makes the overlay
part of the image. Without that symlink a build does not include
anything from the overlay.
