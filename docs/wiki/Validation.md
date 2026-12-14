# Validation and reporting

## Release review checklist

Keep a separate record for each build and firmware combination. Mark an item **untested** if no evidence exists.

- [ ] Record the Nexus Kernel commit, workflow URL, source manifest, compiler version and final configuration.
- [ ] Confirm the build job succeeded and the Image checksum matches.
- [ ] Identify the required modules and device trees for the exact M14 hardware and firmware.
- [ ] Review kernel and module ABI compatibility. Check symbol versions, required exports and module release metadata. A matching release string alone is insufficient.
- [ ] Verify packaging requirements against the actual boot layout and establish an independently tested recovery plan before device testing.
- [ ] Record controlled device-test results and known regressions. Keep experimental artifacts separate from releases.

## Device test record

Only use this matrix for an already validated test installation. This wiki does not provide a flashing procedure.

| Area | Evidence to record |
| --- | --- |
| Identity and boot | Actual kernel release, firmware, cold boot and repeat restart results |
| Display and input | Touch, brightness, lock and wake behaviour |
| Connectivity | Wi-Fi, Bluetooth, mobile data and normal calls |
| Media | Camera preview, video recording, playback, speaker and microphone |
| Power | Charging, idle drain, suspend and resume under comparable conditions |
| Storage and USB | File access, reconnect behaviour and any unexpected resets |

Compare against the same ROM on a known working kernel. Record existing ROM defects separately so they are not automatically attributed to the new kernel.

## Report a problem

Search [existing issues](https://github.com/jaf1887/nexus-kernel-m14x/issues) first. Use one issue per distinct failure and give the earliest failing step in the title.

```text
Title: [Run130] <step> fails with <first error>
Nexus Kernel commit and Actions URL:
Source revision and compiler:
Device model and ROM, if relevant:
Last known working build, if any:
Steps to reproduce:
Expected result:
Actual result:
First error and surrounding lines:
Checks performed and their results:
```

Remove serial numbers, IMEIs, tokens, personal paths and unrelated device logs. Never attach a personal backup or private signing material.

---

[Home](Home.md) · [Device](Device.md) · [Sources](Sources.md) · [Build](Build.md) · [Local](Local.md) · [Artifacts](Artifacts.md) · [Troubleshooting](Troubleshooting.md) · **Validation**
