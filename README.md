<p align="center">
  <img src="assets/shochu-logo.png" alt="Shochu Logo" width="140" />
</p>

<h1 align="center">Shochu</h1>

<p align="center">
  A standalone Windows compatibility tool designed as a replacement for Wine, built from scratch in <strong>H</strong> for <strong>Linux</strong> and <strong>FreeBSD</strong>.
</p>

<p align="center">
  <a href="LICENSE"><img alt="License: BSD-3-Clause" src="assets/badges/license-bsd3.svg" /></a>
  <img alt="Language: H" src="assets/badges/language-h.svg" />
  <img alt="API: Vulkan 1.4" src="assets/badges/api-vulkan14.svg" />
  <img alt="OS: Linux" src="assets/badges/os-linux.svg" />
  <img alt="OS: FreeBSD" src="assets/badges/os-freebsd.svg" />
</p>

---

> [!CAUTION]
> **Anti-Cheat and Online Multiplayer Games:** Shochu is a non-invasive compatibility layer and does not inject code or tamper with game memory. Running anti-cheat protected games through Shochu is still at your own risk, since game publishers control their own detection policies and may flag custom runtimes.

## What It Does

Shochu runs 64-bit and 32-bit Windows applications and games on Linux and FreeBSD `x86_64` as a ground-up replacement for Wine, with no external C or LGPL runtime libraries:

> [!NOTE]
> **Developer's Note:** AI was used throughout development of this project.

- **Windows App and Game Execution:** Includes a standalone prefix bootstrapper, NT kernel daemon, ELF loaders/preloaders, and a PE64/PE32 (WoW64) loader for Windows executables and DLLs.
- **Display and Graphics:** Supports X11/XWayland by default and opt-in native Wayland, with Vulkan 1.4 and OpenGL support. Tested on AMD RADV, with experimental profiles for NVIDIA and Intel GPUs.
- **Audio and Controllers:** Outputs audio through PipeWire and ALSA, and supports DirectInput8, RawInput, and gamepads with rumble.
- **Isolated Game Profiles:** Keeps game-specific workarounds separate from core Windows compatibility code so a fix for one title does not break others.

## Quick Start

Building from source requires **H (`hlc`)**, **Clang / LLD / `llvm-dlltool`**, **GCC** (with `-m32` multilib on Linux), and **MinGW-w64** import libraries (`x86_64-w64-mingw32`, `i686-w64-mingw32`).

```sh
# Build host binaries, Windows PE DLLs, utilities, and NLS tables into out/
./build.sh --optimize=ReleaseSafe

# Run unit and contract tests
./build.sh test

# Initialize a prefix and run a Windows executable
SHOCHUPREFIX=~/.shochu ./out/bin/shochu shochuboot
SHOCHUPREFIX=~/.shochu ./out/bin/shochu hostname.exe
```

See [SHOCHU.md](SHOCHU.md) for all build flags, environment variables, and artifact details.

## Companion Projects

Shochu works alongside these companion libraries:

- **[Bitters](https://github.com/buntatoes/bitters):** Direct3D 8-12 and DXGI to Vulkan translation layer.
- **[Tonic](https://github.com/buntatoes/tonic):** SAPI 5 speech synthesis and voice-command engine.
- **[Coupe](https://github.com/buntatoes/coupe), [Potato](https://github.com/buntatoes/potato), and [Tumbler](https://github.com/buntatoes/tumbler):** Companion geometry, OpenXR 1.1, and AV1 decoder libraries.

## Documentation and Support

- **Reference:** [Technical Reference (SHOCHU.md)](SHOCHU.md) | [Wiki](https://github.com/buntatoes/shochu/wiki) | [3-Tier Compatibility & Game Hooks](docs/GAME_HOOKS.md) | [Inlined Subsystems](docs/INLINED_SUBSYSTEMS.md)
- **Project:** [Changelog](CHANGELOG.md) | [Releases](https://github.com/buntatoes/shochu/releases) | [Contributing](CONTRIBUTING.md) | [Security](SECURITY.md)
- **Bug Reports:** Open an issue on [buntatoes/shochu](https://github.com/buntatoes/shochu/issues) with the application or game title, reproduction steps, hardware/OS/driver details, and scrubbed logs (`SHOCHU_LOG=1` / `BITTERS_TRACE=1`).

## Licensing and Trademarks

- **Code License:** Original source code in this repository is licensed under the **BSD 3-Clause License**. See [LICENSE](LICENSE), `Copyright (c) 2026 buntatoes`.
- **Name and Logo:** The **Shochu** name, wordmark, and logo (`assets/shochu-logo.png`) are `Copyright (c) 2026 buntatoes. All rights reserved.`
- **Trademarks:** Vulkan and SPIR-V are trademarks of The Khronos Group Inc. Linux is a registered trademark of Linus Torvalds. FreeBSD is a registered trademark of The FreeBSD Foundation. DirectX, Direct3D, DXGI, and Windows are trademarks of Microsoft Corporation. Steam is a trademark of Valve Corporation. AMD, Radeon, and Ryzen are trademarks of Advanced Micro Devices, Inc. NVIDIA and GeForce are trademarks of NVIDIA Corporation. Intel and Arc are trademarks of Intel Corporation.
- **Non-Affiliation:** Shochu is an independent open-source project by `buntatoes` and is not affiliated with, endorsed by, or sponsored by any of the organizations listed above.
