# Device and compatibility

| Item | Project target |
| --- | --- |
| Phone | Samsung Galaxy M14 5G |
| Model and device name | SM-M146B · m14x |
| SoC and architecture | Exynos 1330 · ARM64 |
| Device configuration | `arch/arm64/configs/m14x_defconfig` |
| Current ROM reported by owner | One UI 8.5 port from Galaxy S23 FE |
| Kernel base | 5.15.211 |
| Intended release string | `5.15.211-android13-8@jaf1887` |

The ROM's software identity can differ from the physical phone. Choosing an S23 FE device tree because Settings shows the donor model would target the wrong hardware. Other M-series phones and other M14 variants have no compatibility claim here.

## Check the running device

Run these read-only commands in an Android terminal. Record the values together so a later comparison uses one consistent snapshot.

```sh
getprop ro.boot.em.model
getprop ro.product.device
getprop ro.build.display.id
getprop ro.boot.bootloader
uname -r
uname -m
```

A property may be empty or reflect the port. Cross-check the actual phone model with its hardware records. If the results disagree, record the discrepancy before selecting a target. Share only the relevant lines.

## Why older reports mention ReCoreUI

The [September device report](https://github.com/jaf1887/nexus-kernel-m14x/blob/3740cd4ad90c4645e7b7b63cbccfac4a30a201ea/docs/DEVICE.md) recorded ReCoreUI 8.1 Ultra and `5.15.211-android13-8@MrPankaj24`. It predates the owner's One UI 8.5 update. The [archive audit](https://github.com/jaf1887/nexus-kernel-m14x/blob/3740cd4ad90c4645e7b7b63cbccfac4a30a201ea/docs/PROJECT24_2026-09-24_AUDIT.md) describes a prebuilt ReSukiSU image. The current experimental recipe selects BakaSU.

Updating a manager app does not replace the running kernel. Likewise, the intended release string above is a build goal. Capture the actual release string and build evidence separately.

---

[Home](Home.md) · **Device** · [Sources](Sources.md) · [Build](Build.md) · [Local](Local.md) · [Artifacts](Artifacts.md) · [Troubleshooting](Troubleshooting.md) · [Validation](Validation.md)
