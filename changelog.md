# Changelog
All notable changes to this project will be documented in this file.

The format is based on [Keep a Changelog](https://keepachangelog.com/en/1.1.0/),
and this project adheres to [Semantic Versioning](https://semver.org/spec/v2.0.0.html).

## [Unreleased]

## [0.1.0] - 2026-12-23
### Added
- Add support for MidnightBSD 4.1.1 x86-64

### Changed
- Increase the disk to 256 GB, more than a runner has free, so a job runs out
    of space on the runner, where the action detects it, before it does in the
    VM
- Distribute the image as `midnightbsd-<version>-<architecture>.tar.zst`, a zstd
    compressed tar holding a raw `disk.img`, instead of as qcow2. It's a smaller
    download

## [0.0.1] - 2026-04-17
### Added
- Initial release with MidnightBSD 4.0.4 x86-64 support

[Unreleased]: https://github.com/cross-platform-actions/midnightbsd-builder/compare/v0.1.0...HEAD

[0.1.0]: https://github.com/cross-platform-actions/midnightbsd-builder/compare/v0.0.1...v0.1.0
[0.0.1]: https://github.com/cross-platform-actions/midnightbsd-builder/releases/tag/v0.0.1
