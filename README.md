# SuperH GNU Toolchain

This repository contains build scripts for a GNU cross-compilation toolchain targeting the **SuperH (SH)** architecture.

## Supported Targets

The toolchain supports the following SuperH CPU variants:

- SH-2E (`sh2e`)
- SH-4A (`sh4a`)

The GCC multilib configuration is set up to allow generating binaries for both architectures using a single toolchain.

## Components

The toolchain includes:

- GCC cross-compiler
- Binutils (assembler, linker, and related tools)
- Multilib support for SH-2E and SH-4A
- Bare-metal configuration (`--without-headers`)

## Source of Build Scripts

The build scripts were originally taken from the NSWI200 course repository (Charles University):
[NSWI200 repository](https://gitlab.com/mffd3s/nswi200)

They have been modified for the SuperH architecture, including:

- Changing target from the original architecture to `sh-unknown-elf`
- Adding SuperH CPU support (`sh2e`, `sh4a`)
- Adjusting multilib configuration
- Updating installation prefix and build scripts

## License

This project is based on software distributed under the Apache License 2.0.

The original work is from the NSWI200 course repository (Charles University):
[NSWI200 repository](https://gitlab.com/mffd3s/nswi200)

Modifications for the SuperH architecture were made in this repository.

See the `LICENSE` file for full license text.
