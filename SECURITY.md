# Security Policy

## Supported Branches

Security fixes are applied to the default active development branch:

| Branch | Supported |
|--------|-----------|
| `Shochu_Stable` | Yes |
| `unstable` | Yes |
| Legacy upstream branches | No |

## Reporting a Vulnerability

Please **do not** disclose security vulnerabilities in public GitHub issues or pull requests.

Instead, report vulnerabilities privately through **GitHub Security Advisories** on the `buntatoes/shochu` repository (`Security` -> `Advisories` -> `Report a vulnerability`).

When submitting a report, please include:
- Affected component (e.g., `shochu-preloader`, `shochu-loader`, `shochuserver`, `shochu-wayland`, `shochu-install`)
- Architecture and Linux kernel version
- Minimal reproduction steps or proof-of-concept
- Potential impact (e.g., local privilege escalation, symlink race, memory corruption, arbitrary file write)

## Security Architecture Focus Areas

Shochu treats the following boundaries as security-critical:
- **`shochu-preloader`**: Freestanding ELF parsing, segment alignment/bounds checks, `SHOCHUPRELOADRESERVE` range validation, and clean register/stack handoff to `ld-linux`.
- **`shochuserver`**: Prefix directory ownership (`getuid()`), strict `0700`/`0600` permissions on `/tmp/.shochu-<uid>/server-*`, `lock`, and `socket`, handle access-right checks, and bounded 64-byte IPC wire framing.
- **`shochu-wayland`**: Wayland binary wire message length/alignment bounds checking, `SCM_RIGHTS` descriptor handling, and `memfd_create` buffer sizing.
- **`shochu-install`**: Atomic staging directory creation (`0700`) and `O_CREAT | O_EXCL` file writes.
