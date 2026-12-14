# Artifacts and checksums

Extract one run into its own empty directory. Keep the original ZIP and run URL. Mixing output from two attempts can hide a missing file.

## Inventory

| File | Purpose |
| --- | --- |
| `READ_ME_FIRST.txt` | Packaging warning |
| `run130-inputs.txt` | Actual source revisions recorded after integration |
| `compiler.txt` | First line of the Clang version |
| `resolved-nexus.config` | Configuration captured after preflight |
| `kernel.config` | Available output configuration at staging time |
| `build.log` | Combined compiler output if compilation started |
| `Image` and `SHA256SUMS` | Raw kernel and its checksum |
| `modules-not-flashable.tar.gz` | Compiled kernel modules |
| `device-trees-not-flashable.tar.gz` | Device trees and any generated overlays |

Early failures may leave only a few reports. Check the Actions log if the file you need is missing.

## Check the raw kernel on Linux

Run from the extracted directory containing Image and SHA256SUMS. The workflow hashes `staged/Image` before uploading the contents of that directory. After extraction the file is usually just `Image`. This handles either recorded name without editing the manifest.

```bash
awk '$2 == "staged/Image" || $2 == "Image" {print $1 "  Image"}' SHA256SUMS | sha256sum --check -
```

Expect **Image: OK**. A missing entry, read error or mismatch means the check failed. Download the same artifact again into a fresh directory and compare. This manifest covers only Image. It cannot authenticate the author or validate the other archives.

## Inspect without installing

```bash
tar -tzf modules-not-flashable.tar.gz | head -n 20
tar -tzf device-trees-not-flashable.tar.gz | head -n 20
diff -u resolved-nexus.config kernel.config
```

The lists show only the first 20 entries. Inspect the full lists before making a compatibility decision. No diff output with exit status 0 means the configurations match. If they differ, preserve both and trace which build step changed them.

A DTB describes hardware. A DTBO modifies a device tree. A .ko file is a loadable kernel module. The archives do not specify a safe placement for those files on the phone.

---

[Home](Home.md) · [Device](Device.md) · [Sources](Sources.md) · [Build](Build.md) · [Local](Local.md) · **Artifacts** · [Troubleshooting](Troubleshooting.md) · [Validation](Validation.md)
