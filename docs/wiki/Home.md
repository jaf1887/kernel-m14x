# Nexus Kernel · Galaxy M14 5G

This project builds an experimental ARM64 kernel for the **Samsung Galaxy M14 5G (SM-M146B, m14x)** running a **One UI 8.5 port from the Galaxy S23 FE**. The phone determines the kernel target. The S23 FE supplies the ROM.

> [!WARNING]
> **There is no verified installation procedure for this build.** A GitHub Actions archive can contain partial output from a failed job. Do not flash the archive or write its raw Image to a partition.

## Start with your question

| I want to… | Read |
| --- | --- |
| Check the supported phone and understand the older ROM references | [Device and compatibility](Device.md) |
| Find the exact source revisions and understand the Project-24 history | [Source and provenance](Sources.md) |
| Choose a workflow and run the experimental build | [GitHub Actions](Build.md) |
| Inspect a source tree or configuration on Linux | [Local checks](Local.md) |
| Verify a downloaded build and interpret the files | [Artifacts and checksums](Artifacts.md) |
| Diagnose a failed job | [Troubleshooting](Troubleshooting.md) |
| Review a release candidate or report a problem | [Validation and reporting](Validation.md) |

## What counts as progress?

1. **Source checked.** The repository and revision are recorded, the base version matches and the device configuration exists.
2. **Configuration checked.** The resolved settings survive Kconfig dependency resolution.
3. **Compiled.** The job produces a kernel, modules and device trees together.
4. **Compatible.** The module interface and boot layout match the intended firmware.
5. **Device tested.** A maintainer records the exact build and results on the target phone.

These are separate milestones. The current documentation describes the experimental recipe. It does not certify a successful boot.

[Repository](https://github.com/jaf1887/nexus-kernel-m14x) · [Build history](https://github.com/jaf1887/nexus-kernel-m14x/actions) · [Report a problem](https://github.com/jaf1887/nexus-kernel-m14x/issues)

---

**Home** · [Device](Device.md) · [Sources](Sources.md) · [Build](Build.md) · [Local](Local.md) · [Artifacts](Artifacts.md) · [Troubleshooting](Troubleshooting.md) · [Validation](Validation.md)
