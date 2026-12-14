# Reproduce a Run130 attempt

1. Record the main commit and inspect the [workflow](../.github/workflows/jaf-run130-pinned.yml) and [source manifest](wiki/Sources.md). Select Nexus Kernel — Experimental Build in Actions and dispatch on main.
2. For a local reproduction, use a clean Ubuntu 24.04 environment. Follow the workflow package list, including Clang, LLD, LLVM, cross compilers, dtc, pahole and ELF headers. Use the repository root as GITHUB_WORKSPACE. Keep source and output trees separate.
3. Follow the checkout and integration steps in order. Stop at any failed patch. Resolve m14x_defconfig and olddefconfig, then run the [local checks](wiki/Local.md). A requested option can disappear when its dependencies are absent.
4. Reuse the workflow make arguments for Image, modules and dtbs. Retain the compiler version, full commit IDs and resolved config. Runner packages can change, so identical source pins alone cannot guarantee identical bytes.

The numbered nexus-kernel-m14x-experimental bundle retains [Run130 evidence](wiki/Artifacts.md). The diagnostics and config bundles contain available reports and configurations respectively. Early failures may leave neither. Future Nexus-Kernel-M14x-[version].zip packages require independent release review. DO NOT FLASH raw outputs.
