# Source and provenance

The build repository stores scripts and configuration. The workflow fetches the Linux source separately. Record **both** the Nexus Kernel commit selected in Actions and the upstream revisions it used.

## Run130 input manifest

These pins come from the [workflow at the documented revision](https://github.com/jaf1887/nexus-kernel-m14x/blob/3740cd4ad90c4645e7b7b63cbccfac4a30a201ea/.github/workflows/jaf-run130-pinned.yml). Compare future builds with their own workflow and `run130-inputs.txt`.

| Input | Pinned Git commit |
| --- | --- |
| Samsung kernel source | `906601a25962356b037817ed5deaa483b44b9233` |
| BakaSU | `239e1e8871b8fcd51a6e5b3002e0ba522fdd99fb` |
| SUSFS | `7af04b08f86a5f811cbea28805f96d52368e005f` |
| Baseband-guard | `a54e0dc6cf0aff4dd87fec49644a02d2eb612905` |
| Project-24 patches | `82c26549197e0288167514c4054e503049bc1051` |

The [Samsung tree](https://github.com/devhunter1/android_kernel_samsung_s5e8535/commit/906601a25962356b037817ed5deaa483b44b9233) and [BakaSU revision](https://github.com/Baka-SU/BakaSU/commit/239e1e8871b8fcd51a6e5b3002e0ba522fdd99fb) are separate checkouts. Run130 here refers to a selected integration recipe. It does not imply a byte-for-byte reproduction of Project-24.

## Why the base version matters

| Candidate | Assessment |
| --- | --- |
| M14-specific 5.15.153 | Earlier base. Fails the 5.15.211 version check. |
| Exynos 5.15.209 | Closer version, still a different base. |
| devhunter1 5.15.211 | Selected candidate based on the Run128 investigation. Exact correspondence to the September binary remains unresolved. |

Changing `SUBLEVEL` only changes the version declaration. It cannot supply missing fixes, vendor drivers or patches.

## Reproducing a result

Keep the workflow run URL, actual source manifest, compiler version, resolved configuration and output hashes together. Pinned Git commits identify source inputs. The runner image and packages can change, so two runs can still produce different binaries. Investigate a mismatch before treating either as a reference.

Further reading · [Source audit](https://github.com/jaf1887/nexus-kernel-m14x/blob/3740cd4ad90c4645e7b7b63cbccfac4a30a201ea/docs/SOURCE_AUDIT.md) · [Original archive inspection](https://github.com/jaf1887/nexus-kernel-m14x/blob/3740cd4ad90c4645e7b7b63cbccfac4a30a201ea/docs/PROJECT24_ZIP_INSPECTION.md)

---

[Home](Home.md) · [Device](Device.md) · **Sources** · [Build](Build.md) · [Local](Local.md) · [Artifacts](Artifacts.md) · [Troubleshooting](Troubleshooting.md) · [Validation](Validation.md)
