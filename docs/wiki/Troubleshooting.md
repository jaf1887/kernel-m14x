# Troubleshooting a failed build

Open the earliest failed step. Start with its first concrete error and keep about 20 lines on either side. The final make error often reports only that an earlier command failed.

| Symptom | Inspect | Next step |
| --- | --- | --- |
| No build after a push | Actions workflow name and trigger | Start Run130 manually. A README change does not trigger compilation. |
| No Run workflow control | Repository permissions and Actions settings | Confirm write access and that the workflow is enabled on the default branch. |
| Job stays pending | Other Run130 jobs | Check the concurrency group before starting a duplicate. |
| Checkout fails | First Git error and requested SHA | Distinguish an unavailable repository from a missing revision. Keep the expected pin in the report. |
| Source mismatch | Top-level Makefile and checkout SHA | Compare the three version fields with 5.15.211. Reject a different base. |
| Missing m14x_defconfig | Source tree and branch | Verify the exact configuration path on the selected commit. |
| Patch rejected | Patch log, rejected-files.txt and rejected-hunks.tar.gz if present | Record the first failed file and revision. Treat partial integration as incomplete. |
| Preflight prints MISSING | Final kernel.config and the configuration log | Compare resolved settings with the requested inputs. Record the first required mismatch. |
| Compilation stops | build.log | Identify the first compiler or linker diagnostic and include the compiler version. |
| Compiler succeeded but job failed | Output checks and staging step | Check Image size and whether modules and device trees were generated. |
| ZIP exists but Image is missing | Earlier failed steps | Evidence collection can run on failure. The ZIP may contain only logs. |
| Checksum cannot open staged/Image | Manifest entry and current directory | Use the [normalised checksum check](Artifacts.md). A path error differs from a hash mismatch. |

## Find the first useful log entry

From the extracted artifact directory on Linux:

```bash
grep -nEi 'fatal error:|error:|undefined reference|undefined symbol|no rule to make target|killed' build.log | head -n 12
```

Parallel compilation can interleave messages. Read surrounding lines in the full log. If compilation never began, the relevant message will be in the Actions step output instead.

When reporting the problem, include the [minimum evidence](Validation.md) needed to repeat it.

---

[Home](Home.md) · [Device](Device.md) · [Sources](Sources.md) · [Build](Build.md) · [Local](Local.md) · [Artifacts](Artifacts.md) · **Troubleshooting** · [Validation](Validation.md)
