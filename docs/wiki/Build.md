# GitHub Actions build guide

## Choose a workflow

| Workflow | Use it for | What a green result means |
| --- | --- | --- |
| [Kernel CI](https://github.com/jaf1887/nexus-kernel-m14x/actions/workflows/kernel-ci.yml) | Shell syntax, rejection of a mismatched source and optional reference configuration | The scripted checks passed. Compilation is outside this job. |
| [Experimental Image Build](https://github.com/jaf1887/nexus-kernel-m14x/actions/workflows/build-kernel.yml) | Investigating a specified source revision and defconfig | The selected experimental source build passed its own checks. |
| [Run130 Pinned Experimental Build](https://github.com/jaf1887/nexus-kernel-m14x/actions/workflows/jaf-run130-pinned.yml) | Evaluating the current BakaSU recipe with modules and device trees | The combined build passed the workflow's output checks. |

Kernel CI watches changes to scripts, workflows and configs. Documentation-only commits can have no CI run. The two compilation workflows start manually.

## Run the pinned recipe

1. Open [Run130](https://github.com/jaf1887/nexus-kernel-m14x/actions/workflows/jaf-run130-pinned.yml) with repository write access. Choose **Run workflow**, select **main** and confirm.
2. Open the new run. Save its URL and the commit SHA shown in the summary.
3. Expand the job and follow the stages below. The runner uses Ubuntu 24.04 with a 120-minute job timeout. The concurrency group serialises runs, so a pending job may be waiting.
4. Check the job conclusion before downloading `nexus-kernel-m14x-experimental-<run number>`. The evidence upload also runs on failure.

## Read the stages in order

| Stage | Evidence to look for |
| --- | --- |
| Checkout | The requested Git revision, base 5.15.211 and the M14 defconfig file |
| Integration | A completed input manifest and no unresolved patch rejects |
| Configuration | `m14x_defconfig` followed by `olddefconfig`, preflight and a recorded compiler version |
| Compilation | LLVM builds `Image modules dtbs` in one output tree |
| Output checks | A nonempty Image, at least one module and at least one DTB or DTBO |
| Staging | Available reports and binaries copied into the artifact |

A single device tree can satisfy the file-count check. Confirm it is the right one for the target board. Continue with [artifact inspection](Artifacts.md) or [failure diagnosis](Troubleshooting.md).

---

[Home](Home.md) · [Device](Device.md) · [Sources](Sources.md) · **Build** · [Local](Local.md) · [Artifacts](Artifacts.md) · [Troubleshooting](Troubleshooting.md) · [Validation](Validation.md)
