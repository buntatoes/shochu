# Shochu — Planned & In-Progress Inlined Subsystems

To avoid unnecessary repository sprawl for tightly coupled Win32 runtime components, the following **from-scratch H subsystem namespaces** are planned / in progress directly inside **Shochu** (rather than maintained as separate repositories; dedicated `shochu/src/ouzo/` and `shochu/src/pumpkin/` directories are reserved namespaces rather than standalone directories today).

---

## 1. Ouzo *(Planned / In-Progress Namespace — target: `shochu/src/ntdll/` / future `shochu/src/ouzo/`)*
- **Planned to Replace:** `contrib/xalia` (legacy `.NET`/Mono gamepad-to-UI navigation helper)
- **Scope:** Shochu's planned **pure-H gamepad-to-Win32 HWND / UI Automation launcher navigator**. Ouzo will read Linux gamepad (`evdev` / XInput) navigation inputs and drive Win32 dialog/launcher focus, button activation, and window rules directly inside Shochu's native window/input subsystem — eliminating the `.NET Framework` / Mono dependency previously needed solely to navigate game launchers with a controller.

## 2. Pumpkin *(Planned / In-Progress Namespace — target: `shochu/src/dlls/` / future `shochu/src/pumpkin/`)*
- **Planned to Replace:** Prebuilt MSVC C++ ICU PE DLL tarballs (`icu-6.8.2-{x86,x86_64}.tar.xz`)
- **Scope:** Shochu's planned **`x86_64` and `i386` (Win64/WoW64) Unicode & CLDR runtime**, extending Shochu's existing pure-H Windows 10 `icu.dll` implementation with versioned `icuuc68.dll`, `icuin68.dll`, and `icudt68.dll` compatibility exports. Building Pumpkin directly inside Shochu removes the need for prebuilt binary ICU tarballs.
- **Licensing Note:** Implements open, royalty-free Unicode / UAX algorithms and CLDR data tables under Unicode-3.0 / Unicode-DFS-2016 data licensing.
