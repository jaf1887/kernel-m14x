# Local checks on Linux

Use these checks before spending time on an Actions build. Run them from the Nexus Kernel repository root. They need Bash, Git and standard Linux tools. The first checks do not compile a kernel.

```bash
git clone https://github.com/jaf1887/nexus-kernel-m14x.git
cd nexus-kernel-m14x
git rev-parse HEAD
for script in scripts/*.sh; do bash -n "$script" || exit 1; done
```

## Check an existing source checkout

Set the path to a separate Linux kernel checkout containing the top-level Makefile.

```bash
kernel_dir="$HOME/src/android_kernel_samsung_s5e8535"
git -C "$kernel_dir" rev-parse HEAD
EXPECTED_KERNEL_VERSION=5.15.211 bash scripts/verify-source.sh "$kernel_dir"
test -f "$kernel_dir/arch/arm64/configs/m14x_defconfig" && echo "M14 defconfig present"
```

[verify-source.sh](https://github.com/jaf1887/nexus-kernel-m14x/blob/3740cd4ad90c4645e7b7b63cbccfac4a30a201ea/scripts/verify-source.sh) reads VERSION, PATCHLEVEL and SUBLEVEL. Exit 2 means the source path or Makefile is missing. Exit 3 means the version differs. Compare the printed Git revision with the [input manifest](Sources.md) separately.

## Check a resolved configuration

Use the full text configuration from the build, rather than a compressed binary or the starting defconfig. Adjust the path to your extracted artifact.

```bash
bash scripts/kernel-preflight.sh "$HOME/Downloads/nexus-run/kernel.config"
```

[Preflight](https://github.com/jaf1887/nexus-kernel-m14x/blob/3740cd4ad90c4645e7b7b63cbccfac4a30a201ea/scripts/kernel-preflight.sh) checks ARM64, the selected integration options, module support, module versioning, the local version and the security-module list. It reports additional networking and cgroup options separately. A diagnostic NO in that final group does not by itself fail the script.

Exit 2 means the supplied file does not exist. Exit 3 identifies unmet required settings. Run130 also checks that automatic local versioning is disabled. Review the final configuration after dependency resolution before drawing conclusions.

## Which local script does what?

- [prepare-kernel.sh](https://github.com/jaf1887/nexus-kernel-m14x/blob/3740cd4ad90c4645e7b7b63cbccfac4a30a201ea/scripts/prepare-kernel.sh) takes SOURCE_URL and SOURCE_REF and expects a fresh working directory. It checks the base and prepares the BakaSU checkout. It does not reproduce the complete Run130 sequence.
- [build-image.sh](https://github.com/jaf1887/nexus-kernel-m14x/blob/3740cd4ad90c4645e7b7b63cbccfac4a30a201ea/scripts/build-image.sh) expects Clang, a prepared kernel tree and a resolved configuration. Its default output is `work/out/arch/arm64/boot/Image` with `work/out/Image.sha256`. It builds the raw Image only.
- Use the [pinned workflow](Build.md) when comparing modules, device trees and the kernel from one build.

---

[Home](Home.md) · [Device](Device.md) · [Sources](Sources.md) · [Build](Build.md) · **Local** · [Artifacts](Artifacts.md) · [Troubleshooting](Troubleshooting.md) · [Validation](Validation.md)
