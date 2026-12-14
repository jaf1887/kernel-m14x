# Known issues

- The alternate Image workflow requires a [reference configuration](../configs/README.md) absent from main. Run130 generates its own.
- The earlier [SUSFS patch failure](RUN130_BUILD1_SUSFS_FAILURE.md) illustrates context drift. Inspect rejected hunks before retrying.
- The local 35308 output configuration examined during migration lacked baseband_guard in CONFIG_LSM. It fails Run130 preflight. This observation applies only to that local output.
- Some Project-24 changes remain unported. No complete hardware or stability result establishes compatibility for this revision.
