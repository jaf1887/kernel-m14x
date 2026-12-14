# JAF Kernel to Nexus Kernel

The original jaf1887/kernel-m14x repository moved in place to jaf1887/nexus-kernel-m14x. Local backup/pre-nexus and a verified full-history bundle preserve main at cc2a90e. The audit covered four branch tips and three tags. Only main advances.

| Classification | Decision |
| --- | --- |
| Safe | Rename project headings, live URLs, step labels, artifact prefixes, wiki navigation and the internal integration root variable |
| Build-sensitive | Preserve workflow filenames for dispatch URLs, concurrency keys for mutual exclusion, original config paths, backup directories and release assertions |
| Historical | Keep old tags, release assets, audit titles, Run130 run references and prior artifact names in incident records |
| Attribution | Keep jaf1887 as maintainer and retain original contributor names, patch origins and licence notices |

For existing builder clones run `git remote set-url origin https://github.com/jaf1887/nexus-kernel-m14x.git`. Earlier downloads used resolved-jaf.config. Current Run130 uses resolved-nexus.config. The separate 35308 test release references ee6f4c6d. The main Run130 recipe remains at 239e1e8.

## Release decision

Run130 disables CONFIG_LOCALVERSION_AUTO and sets CONFIG_LOCALVERSION explicitly. External LOCALVERSION, source localversion files and vendor setlocalversion logic can also affect the final string. Check make kernelrelease and generated utsrelease.h before comparing uname -r. KBUILD_BUILD_USER and KBUILD_BUILD_HOST normally affect the Linux banner and /proc/version. They remain unchanged to avoid unrelated build differences. No compiled identity change has been validated. See the [module assessment](COMPATIBILITY.md).
