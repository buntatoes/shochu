<p align="center">
  <img src="assets/shochu-logo.png" alt="Shochu Logo" width="140" />
</p>

<h1 align="center">Shochu</h1>

<p align="center">
  A standalone Windows compatibility runtime built from scratch in <strong>H</strong> for <a href="https://github.com/buntatoes/pisco">Pisco</a>, currently targeting <strong>FreeBSD</strong> with no C or LGPL runtime dependencies.
</p>

<p align="center">
  <a href="LICENSE"><img alt="License: BSD-3-Clause" src="assets/badges/license-bsd3.svg" /></a>
  <img alt="Language: H" src="assets/badges/language-h.svg" />
  <img alt="API: Vulkan 1.4" src="assets/badges/api-vulkan14.svg" />
  <img alt="OS: FreeBSD" src="assets/badges/os-freebsd.svg" />
</p>

---

> [!NOTE]
> **Developer's Note:** Shochu is an early-alpha solo project under active development. Features are incomplete and behavior may change between builds. AI was used throughout this project for coding/development.

> [!CAUTION]
> **Anti-Cheat and Online Multiplayer Games:** Shochu is a non-invasive compatibility layer and does not inject code or tamper with game memory. Even so, running anti-cheat protected games through Shochu or Pisco is at your own risk. Game publishers control their own detection policies and may flag or ban accounts using custom compatibility runtimes.

## What It Does

Shochu runs 64-bit and 32-bit Windows applications and games on FreeBSD `x86_64` without Wine or external C/LGPL runtime libraries:

- **Windows App and Game Execution:** Provides a standalone prefix bootstrapper, NT kernel daemon, and PE64/PE32 loader for running Windows executables and DLLs.
- **Display and Graphics:** Supports X11/XWayland by default (for Steam Overlay compatibility) and opt-in native Wayland, with Vulkan 1.4 and OpenGL support. Currently verified on AMD RADV, with experimental profiles for NVIDIA and Intel GPUs.
- **Audio and Controllers:** Outputs audio through PipeWire and ALSA, and supports DirectInput8, RawInput, and gamepads with rumble.
- **Isolated Game Profiles:** Keeps game-specific workarounds separate from core Windows compatibility code so fixes for one title do not break others.

## Quick Start

Building from source requires **H (`hlc`)**, **Clang / LLD / `llvm-dlltool`**, **GCC** (with `-m32` multilib), and **MinGW-w64** import libraries (`x86_64-w64-mingw32`, `i686-w64-mingw32`).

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

## Ecosystem

Shochu is the Windows runtime core of the Pisco compatibility stack:

- **[Pisco](https://github.com/buntatoes/pisco):** Steam Play compatibility tool and launcher.
- **[Bitters](https://github.com/buntatoes/bitters):** Direct3D 8-12 and DXGI to Vulkan translation layer.
- **[Tonic](https://github.com/buntatoes/tonic):** SAPI 5 speech synthesis and voice-command engine.
- **[Coupe](https://github.com/buntatoes/coupe), [Potato](https://github.com/buntatoes/potato), and [Tumbler](https://github.com/buntatoes/tumbler):** Companion geometry, OpenXR 1.1, and AV1 decoder libraries.

## Documentation and Support

- **Reference:** [Technical Reference (SHOCHU.md)](SHOCHU.md) | [Wiki](https://github.com/buntatoes/shochu/wiki) | [3-Tier Compatibility & Game Hooks](docs/GAME_HOOKS.md) | [Inlined Subsystems](docs/INLINED_SUBSYSTEMS.md)
- **Project:** [Changelog](CHANGELOG.md) | [Releases](https://github.com/buntatoes/shochu/releases) | [Contributing](CONTRIBUTING.md) | [Security](SECURITY.md)
- **Bug Reports:** Open an issue on [buntatoes/shochu](https://github.com/buntatoes/shochu/issues) (or [buntatoes/pisco](https://github.com/buntatoes/pisco/issues) for Steam Play issues) with the game title, AppID, reproduction steps, hardware/OS/driver details, and scrubbed logs (`PISCO_LOG=1` / `BITTERS_TRACE=1`).

## Licensing and Trademarks

- **Code License:** Original source code in this repository is licensed under the **BSD 3-Clause License**. See [LICENSE](LICENSE), `Copyright (c) 2026 buntatoes`.
- **Name and Logo:** The **Shochu** name, wordmark, and logo (`assets/shochu-logo.png`) are `Copyright (c) 2026 buntatoes. All rights reserved.`
- **Trademarks:** Vulkan and SPIR-V are trademarks of The Khronos Group Inc. Linux is a registered trademark of Linus Torvalds. FreeBSD is a registered trademark of The FreeBSD Foundation. DirectX, Direct3D, DXGI, and Windows are trademarks of Microsoft Corporation. Steam, Steam Play, and Proton are trademarks of Valve Corporation. AMD, Radeon, and Ryzen are trademarks of Advanced Micro Devices, Inc. NVIDIA and GeForce are trademarks of NVIDIA Corporation. Intel and Arc are trademarks of Intel Corporation.
- **Non-Affiliation:** Shochu is an independent open-source project by `buntatoes` and is not affiliated with, endorsed by, or sponsored by any of the organizations listed above.
