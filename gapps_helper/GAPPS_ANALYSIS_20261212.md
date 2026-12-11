# M8 — GApps on LineageOS 24 (Android 17): where it fails and what can be done
Written Sat 2026-12-12 ~02:45 WIB. Analysis + server simulation only. **Phone not touched. Nothing here was tested on the phone.**
Detail and line-level sources: `GAPPS_PLAN_20261211.md` (package/installer study), `GAPPS_RESEARCH_CHILD_20261212.md` (tonight's reference search), `ISSUES_20261211.md` I88 (real test 01:23-01:39).

## 1. MindTheGapps vs NikGapps (and others)
| | MindTheGapps 17.0.0 | NikGapps | LiteGapps / BiTGApps |
|---|---|---|---|
| Android 17 for 32-bit ARM? | **Yes** — the only one found (LineageOS wiki link). PROVEN | **No**, arm64 only. PROVEN (https://sourceforge.net/p/nikgapps/activity/) | LiteGapps arm stops at Android 16 (its README, PROVEN earlier); BiTGApps arm64 only (secondary source only) |
| Tools it brings | toybox 0.8.3 without `unzip` → uses the recovery's `unzip` (`-t`, `-o`). PROVEN (its update-binary L123-131) | its own BusyBox 1.36.1 (per its changelog; installer text not read) | not examined |
| How it finds system | `/dev/block/bootdevice/by-name/system` hard-coded for old fstab format. PROVEN (L163-168) | not read | — |
| Where Play Services goes | inside an **APEX with EROFS payload** (`product/apex/com.google.android.gmssystem.prodvic.apex`). PROVEN | n/a for arm | — |
So NikGapps' friendlier installer does not help: there is no NikGapps for this phone's CPU type on Android 17.

## 2. Where the M8 fails
| # | Failure | Cause | Status |
|---|---|---|---|
| 1 | Installer cannot find system | TWRP 3.0.2-0 has no `/dev/block/bootdevice`; real path is `/dev/block/platform/msm_sdcc.1/by-name` | PROVEN on the phone 01:24; symlink workaround worked 01:31 |
| 2 | Installer stops at `unzip -t` | BusyBox 1.22 unzip has no `-t` (option string `-d:lnopqxv`) | PROVEN on the phone and with a BusyBox 1.22.1 built on the server |
| 3 | Play Services cannot load | kernel 3.4.113 has no EROFS; apexd cannot mount the GMS APEX | PROVEN from kernel source + package; never observed on a booted phone |
| 4 | Our v1 companion zip died (`invalid zip magic 00000000`) | BusyBox 1.22 unzip walks the file front to back and never uses the index at the end. An APEX has padding/signing data after the last entry, so the old unzip ends with an error **after** the payload was already written; v1 treated that error as fatal | Server, BusyBox 1.22.1 upstream: payload comes out intact (sha256 a574571f…c43512) and unzip then exits with an error ("zip flags 1 and 8 are not supported"). The phone's exact message was not reproduced (TWRP's BusyBox is a fork). Cause = PROVEN in kind, exact byte = child's simulation |

## 3. Possible fixes
| Fix | Idea | Verdict |
|---|---|---|
| **FIX-A** helper zip (no ROM change) | One zip flashed before and after MindTheGapps. Before: makes the `bootdevice` link and an `unzip -t` wrapper in RAM. After: reads the APEX payload directly with `fsck.erofs --offset=8192 --extract` (no unzip), places Play Services as `product/priv-app/PrebuiltGmsCore`, moves its 2 permission files, removes the APEX, fixes the addon.d list | **BUILT, simulated, UNTESTED ON THE PHONE.** `release/gapps_fixA/` |
| ROM-side: teach `apexd` to open EROFS APEXes without kernel EROFS | extract + bind-mount, or erofsfuse | **Not built.** apexd may only mount labeled filesystems and exec toolbox (`apexd.te:111,160`); files of an extracted/FUSE mount get the wrong SELinux labels; `MountPackageImpl`/`VerifyMountedImage` (`apexd.cpp:443,328`) are boot-critical. Large, no reference, cannot be judged without a phone. Building it blind would be guesswork |
| ROM-side: convert at first boot | init service rewriting /system | **Not built.** Writing system files at runtime is forbidden by SELinux neverallow rules on a `user` Enforcing build (from memory of AOSP policy — GUESS, not re-read tonight) |
| Kernel: backport EROFS to 3.4 | — | No reference found. Not attempted |
| Newer TWRP | 3.7.0_9-0 for m8 is mentioned by secondary sources only | Would only remove failures 1-2, not 3; recovery is off-limits on her phone |
Result: **one** sensible fix (FIX-A). No extra ROM was built, because no ROM-side change has a basis; the ROM stays the tested user2.

## 4. Why FIX-A has a chance — and what is unknown
- Precedent (PROVEN it exists, not our case): a LineageOS 24 port for the Galaxy A80 (kernel 4.14, no EROFS) extracted `PrebuiltGmsCoreVic` + permissions into `/product` and reports Play working — but Permissive and baked into the ROM: https://xdaforums.com/t/rom-17-0-unofficial-r1q-lineageos-24-0-with-gapps-for-samsung-galaxy-a80-stable.4810853/post-90843205
- Server simulation with only BusyBox 1.22.1 tools + the ARM `fsck.erofs` under emulation: extraction, placement, addon.d list, second run — all pass (`release/gapps_fixA/README_FIX-A.md`, `server_simulation.sh`).
- UNKNOWN until the phone test: mounting and RAM-only patching from inside a flashed zip on TWRP 3.0.2-0; SELinux labels of the new files; whether Play Services runs on kernel 3.4 at all (no fs-verity, no dm-verity, Enforcing); Play Integrity.
