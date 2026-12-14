# Compatibility boundary

The target is SM-M146B (m14x), Exynos 1330, ARM64. The documented firmware context is a Galaxy S23 FE One UI 8.5 port. Similar marketing names, stock firmware and other ports need separate evidence.

Retain 5.15.211-android13-8@jaf1887. Changing the suffix alters uname -r, the normal lib/modules release directory and module vermagic. Some loaders use versioned symbols, others also depend on filenames, signatures or vendor paths. Check every required module against the built symbol table, CRCs, namespaces and signing policy. Check the firmware's actual search paths and load lists too.

Before considering 5.15.211-android13-8-nexus, compare both builds against the same vendor inventory, verify boot header, ramdisk, DTB and overlay selection, then test recovery and module loading on the exact board. No equivalent evidence exists for the proposed suffix. See [release mechanics](KERNEL_LOCALVERSION.md).
