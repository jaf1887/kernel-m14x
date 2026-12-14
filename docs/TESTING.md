# Evidence by stage

| Gate | Evidence required |
| --- | --- |
| Documentation | Render README in both themes, resolve links and check warnings |
| Workflow | Parse YAML, lint expressions, check shell syntax and reject a mismatched source |
| Compilation | Successful make exit, matching config, Image hash, modules and DTBs from one run |
| Packaging | Compare unpacked header, offsets, ramdisk and board data with known firmware |
| Boot | Authorised physical test with recovery available, kernel log and actual uname |
| Hardware | Record module errors, storage, display, touch, calls, mobile data, Wi-Fi, cameras and charging |
| Stability | Repeat cold boots and suspend cycles, log temperature and faults under a defined workload against a baseline |

Record unknowns explicitly using the [test record](wiki/Validation.md). Stop on an unexplained failure. No CI step authorises flashing.
