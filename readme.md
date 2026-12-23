# MidnightBSD Builder

This project builds the MidnightBSD VM image for the
[cross-platform-actions/action](https://github.com/cross-platform-actions/action)
GitHub action. The image contains a standard MidnightBSD installation. It will
install the following packages:

* bash
* curl
* rsync
* sudo

Except for the root user, there's one additional user, `runner`, which is the
user that will be running the commands in the GitHub action. This user is
allowed use `sudo` without a password.

## Architectures and Versions

The following architectures and versions are supported:

| Version | x86-64 |
|---------|--------|
| 4.1.1   | ✓      |
| 4.0.4   | ✓      |

## Building Locally

### Prerequisite

* [Packer](https://www.packer.io) 1.15.1 or later
* [QEMU](https://qemu.org)
* [zstd](https://github.com/facebook/zstd), to compress the resulting image
* GNU tar, for its `--sparse` option. On macOS it's available as `gtar` from
    Homebrew (`brew install gnu-tar`)

### Building

1. Clone the repository:
    ```
    git clone https://github.com/cross-platform-actions/midnightbsd-builder
    cd midnightbsd-builder
    ```

2. Run `build.sh` to build the image:
    ```
    ./build.sh <version> <architecture>
    ```
    Where `<version>` and `<architecture>` are the any of the versions or
    architectures available in the above table.

The above command will build the VM image and the resulting disk image will be
at the path: `output/midnightbsd-4.0.4-x86-64.tar.zst`.

## Additional Information

The image is distributed as a zstd compressed tar,
`midnightbsd-<version>-<architecture>.tar.zst`, holding `disk.img`, the raw
disk. qcow2 is not used: its own compression has to keep the image writable, so
it compresses worse than a solid stream.

Blocks the installation doesn't use are holes in the raw disk, which the tar
records instead of storing zeroes. Neither end has to read or write the full
256 GB. The compression window is kept at zstd's default decompression limit, so
no extra options are needed to unpack the image. Use GNU tar (`gtar` on macOS), as
macOS's own tar writes out the holes:

```
curl -sL <url>/midnightbsd-<version>-<architecture>.tar.zst | zstd -dc | tar -x
```
