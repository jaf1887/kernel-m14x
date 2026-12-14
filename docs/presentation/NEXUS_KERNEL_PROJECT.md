# Nexus Kernel · How does a phone recognise a touch?

**A sixth-form computer science presentation by jaf1887**

## 1 · Follow one tap

Imagine touching the calculator's 7 key. The touch controller detects a change and signals the processor. A Linux driver reads the coordinates and reports an input event. Android routes the event to the correct window. The calculator decides which number to display.

The kernel is the privileged part of an operating system. It shares processor time, protects memory and controls access to hardware. Android uses Linux because it provides these services and a driver framework that manufacturers can adapt across devices.

## 2 · Why one phone?

The Galaxy M14 5G uses an Exynos 1330. ARM64 describes the 64-bit instruction set targeted by our compiler. It tells us how the processor understands instructions. It cannot tell us which interrupt line connects the touch controller. That information belongs in the board description and drivers.

A device tree describes hardware resources. A configuration selects the code to build. If either is wrong, Linux might start while the touchscreen stays silent.

## 3 · From source to evidence

Draw this sequence on the board.

**Source commits → board configuration → Clang and linker → Image, modules and device trees → checks**

Git commit IDs identify dependency revisions. A branch name can move between experiments. The m14x_defconfig gives a starting point and olddefconfig resolves dependencies. Compare the final configuration with what was requested.

GitHub Actions runs this sequence on a separate computer. Continuous integration makes the checks repeatable. Delivery here means collecting evidence for review. Deployment to a phone requires a separate decision.

## 4 · A debugging demonstration

Open the [preflight script](../../scripts/kernel-preflight.sh). Ask the class whether enabling one security feature guarantees it is active. The script checks both the build option and the list of security modules. A local configuration lacked baseband_guard in that list. The gate stopped the attempt before a misleading success could be reported.

For a compiler failure, save the first error and the exact inputs. Compare with a known revision, change one variable and repeat. A late missing-file error may simply follow an earlier patch failure.

## 5 · Why a name matters

A loadable module is compiled separately and expects particular kernel interfaces. A loader can check version information and checksums for exported symbols. A cosmetic suffix can change where modules are found. Keeping the old suffix removes one variable while we investigate the others.

Root access also increases the damage a compromised program can cause. Protect private logs and require a recovery route before hardware trials.

## 6 · My contribution and limits

The repository history records my selection of the BakaSU revision (3dcb57e), documentation of the firmware context (3740cd4) and eight-page project wiki (cc2a90e). These demonstrate dependency management, technical research and communication. Linux, Samsung drivers and the integrated extensions come from [upstream developers](../UPSTREAM_CREDITS.md).

My next experiment would repeat the build with recorded tool versions, compare symbol checksums and investigate any differences. Boot, touch input, radio operation and sustained stability each need their own evidence.

**Closing question** · If the compiler succeeds but the screen ignores a tap, which parts of the chain would you check first?
