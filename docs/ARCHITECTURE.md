# From Android to the board

An Android service reaches Linux through system calls and driver interfaces. The scheduler allocates CPU time, virtual memory isolates processes and the security framework checks access. A driver translates a request into operations the Exynos 1330 hardware understands.

The ARM64 Image contains built-in code. The device tree describes board resources such as clocks, interrupt lines and buses. Overlays can adjust the description for a board variant. Loadable modules extend the running kernel through exported symbols. Each boundary can fail independently.

Run130 checks out the Samsung tree separately from this builder. [Integration](../scripts/integrate-run130.sh) precedes defconfig resolution so Kconfig can see new options. The workflow requests Image, modules and DTBs from one output tree. Review the [module and device tree analysis](DTB_MODULE_COMPATIBILITY.md) before assessing any firmware pairing.
