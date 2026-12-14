#!/bin/bash
set -euo pipefail
cd "${1:?Pass a directory containing samsung and bakasu checkouts}"
test "$(git -C samsung rev-parse HEAD)" = 906601a25962356b037817ed5deaa483b44b9233
test "$(git -C bakasu rev-parse HEAD)" = ee6f4c6d95aceb355856382e933b796e32df47d1
test "$(git -C bakasu rev-parse --is-shallow-repository)" = false
git -C bakasu diff --quiet
if ! test -e samsung/drivers/kernelsu; then
  ln -s ../../bakasu/kernel samsung/drivers/kernelsu
fi
test "$(realpath samsung/drivers/kernelsu)" = "$PWD/bakasu/kernel"
grep -qF 'source "drivers/kernelsu/Kconfig"' samsung/drivers/Kconfig || sed -i '/^endmenu/i source "drivers/kernelsu/Kconfig"' samsung/drivers/Kconfig
grep -qF 'obj-$(CONFIG_KSU) += kernelsu/' samsung/drivers/Makefile || printf '\nobj-$(CONFIG_KSU) += kernelsu/\n' >> samsung/drivers/Makefile
export PATH=/usr/lib/llvm-23/bin:$PATH
export KBUILD_BUILD_USER=jaf1887 KBUILD_BUILD_HOST=m14x
export CCACHE_DIR=$PWD/cache
export ARCH=arm64 LLVM=1 CROSS_COMPILE=aarch64-linux-gnu- CROSS_COMPILE_ARM32=arm-linux-gnueabihf-
build() { make -C samsung O="$PWD/out" CC="ccache clang" -j"$(nproc)" "$@"; }
if [[ -e out ]]; then echo "Use a clean build directory" >&2; exit 2; fi
build m14x_defconfig
samsung/scripts/config --file out/.config --disable LOCALVERSION_AUTO --set-str LOCALVERSION '@jaf1887' --enable KSU --enable KSU_TRACEPOINT_HOOK --disable KSU_SUSFS
build olddefconfig
for item in CONFIG_ARM64 CONFIG_MODULES CONFIG_MODVERSIONS CONFIG_KSU CONFIG_KSU_TRACEPOINT_HOOK CONFIG_CFI_CLANG; do
  grep -Fx "$item=y" out/.config
done

build Image modules dtbs
build modules_install INSTALL_MOD_PATH="$PWD/modules-35308" INSTALL_MOD_STRIP=1
