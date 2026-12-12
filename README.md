# LineageOS 24.0 (Android 17) for HTC One M8 (`m8`) — patch set

Unofficial port. This repo holds everything that was changed outside the device, kernel and vendor repos,
plus the manifest needed to rebuild the tree. It matches the build
`lineage-24.0-20261211-UNOFFICIAL-m8-user2-RELEASE.zip`
(sha256 `04f187a0197630ec1cbf6c7f8b7cc78a93abc4a9d38eccaa9857240c8a854270`).

The port was written with heavy LLM assistance. Read "Status" before relying on it.

## Where the source is

| Path in the tree | Repo | Branch | Commit |
|---|---|---|---|
| `device/htc/m8` | https://github.com/eiarf/android_device_htc_m8 | `lineage-24.0` | `22e84ab66b7a1c4cab43b2b35cd57cb270355115` = the build above; branch head is now `e02c5a465b186796d66294c9ac6c59b2c2cfb837` (adds only the optional `M8_WITH_GAPPS` switch, off by default) |
| `device/htc/m8-common` | https://github.com/eiarf/android_device_htc_m8-common | `lineage-24.0` | `bf0c8999f284d20e2fa8a90bf1b86e0bdacaab37` |
| `device/htc/msm8974-common` | https://github.com/eiarf/android_device_htc_msm8974-common | `lineage-24.0` | `563cffb4870fac850f1163070bb111ad909ac6e5` |
| `kernel/htc/msm8974` (3.4.113, GPL) | https://github.com/eiarf/android_kernel_htc_msm8974 | `lineage-24.0` | `ce1781bcbfc53c72775ccaf4e4acd47f8af65097` = the build above; branch head is now `2f0b4054cfb76e6d2586ab8c0e23f552631d22a5` (adds one UNTESTED `spi_qsd` fix, see "user3" below) |
| `vendor/htc` (unchanged) | https://github.com/eiarf/proprietary_vendor_htc | `lineage-24.0` | `0b4a15c042f8af8c7509906ec92a0c49f291b4ee` |

These five are forks of TARKZiM's `lineage-21.0` trees (XDA thread 4651894). The other 28 changed projects
(frameworks/base, frameworks/av, bionic, system/core, ...) are kept here as patches instead of 28 forks.

## Contents

- `local_manifests/m8.xml` — local manifest (the five forks above + legacy MSM8974 HALs).
- `patches/<project>/*.patch` — 81 patches for 28 projects, `git format-patch` output. 79 of them are the tested `user2` build; `frameworks__base/0014` and `system__core/0007` are the UNTESTED `user3` additions.
- `patches/PROJECTS.txt` — `<project path> <base commit> <patch count>`.
- `patches/FIXTURES.txt` — two symlinks the tree needs.
- `PROJECTS_UPSTREAM.txt` — upstream URL and base commit of every patched project.
- `apply_patches.sh` — applies everything; safe to run twice.
- `CHECKPOINT.md` — project state notes (public copy).
- `gapps_helper/` — UNTESTED GApps helper scripts + analysis (no Google files, no binaries).
- `gapps_builtin/` — UNTESTED recipe for an optional variant with Google apps built in at build time
  (two build files; no Google files, no zips).
- `pinned_manifest.xml` — `repo manifest -r` of the build tree with the patched projects set back to their
  base commits and the five device repos pointed at the forks. Generated, never used for a sync.

## Rebuild

```
repo init -u https://github.com/LineageOS/android.git -b lineage-24.0 --git-lfs
mkdir -p .repo/local_manifests && cp <this repo>/local_manifests/m8.xml .repo/local_manifests/
repo sync
<this repo>/apply_patches.sh "$PWD" <this repo>/patches
source build/envsetup.sh
lunch lineage_m8-cp2a-user
m bacon
```

The patches were made on the base commits in `PROJECTS.txt` (LineageOS `lineage-24.0` as synced on
2026-12-10). On a newer sync some may need a rebase; `pinned_manifest.xml` records the exact revisions.

Build switches in the device trees (all off by default = the release build):
`M8_BRINGUP=true` (userdebug bring-up extras), `M8_OWNER_TEST=true` (adb key on a user build) and
`M8_WITH_GAPPS=true` (Google apps built in, see `gapps_builtin/`; UNTESTED). The first two
expect your own adb public key at `device/htc/m8/security/adbkey_bringup.pub`; no key is in the repos.

## Status

- The release zip above was never booted in exactly that form. Its twin (same tree, plus an adb key and
  one USB property) was installed and tested on one phone: firmware 4.19.707.2, hboot 3.19, TWRP 3.0.2-0.
- SELinux Enforcing, `user` build. No SIM was ever inserted: telephony is untested.
- GApps do not work on this build as-is (kernel 3.4 cannot mount the EROFS APEX that carries Play Services in
  MindTheGapps 17). `gapps_helper/` holds the scripts of an experimental helper zip and the analysis;
  it has NEVER been tested on a phone.
- A variant with Google apps built in was built on 2026-12-12 (`gapps_builtin/`). It has NEVER been booted
  on a phone; whether Play Services runs on this kernel is unknown.
- **`user3` (2026-12-12, UNTESTED, never booted on a phone)** = `user2` + three small changes: the kernel commit
  `2f0b4054` (`spi_qsd`: do not resume a SPI bus whose resources could not be taken; suspected cause of the
  once-per-boot "L2 Error" line, not proven), `frameworks__base/0014` (no fs-verity setup attempt on devices
  without fs-verity) and `system__core/0007` (ENOENT on `cgroup.procs` logged at debug level). To rebuild
  exactly `user2`, check the kernel out at `ce1781bc` and leave those two patches out. See `CHECKPOINT.md` section 11.
- Rebuilding from this repo on another machine has not been tried.
- The build server carried two uncommitted local changes in `build/soong` (a custom ninja path of the
  rented server). They are not part of the port and are not included.
