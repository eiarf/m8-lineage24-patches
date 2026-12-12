> Public copy of the project checkpoint (working notes, partly Indonesian). Device serial, storage IDs and local paths removed. Written with LLM assistance.

# CHECKPOINT — HTC One M8 `m8` (LineageOS 24.0 / Android 17) [HOT_STATE]
```yaml
UPDATED: "2026-12-12 15:16 WIB (Sat)"  # section 11 = user3 (her orders 14:34/14:38): 4 builds done, UNTESTED, phone not touched; sections 1-6 = state at 00:45 (history); section 7 sources; section 8 FIX-A; section 9 = ROM with Google BUILT IN (her order 12:41), finished 13:14, built + on laptop, UNTESTED, phone not touched; section 10 = source push of 14:08. Time stamp of the previous edit was written as 13:20 by mistake; the real time was 13:14.
PHASE: 3   # booted to UI; `user` build 2 (WebView fix), SELinux Enforcing; FINISH_PLAN stage 4 (GApps test, rescue, XDA draft)
ACTIVE_ROLE: "BUILDER, no more ROM builds allowed (budget used: r13 + one fix round = user2). Last ROM steps: 102_user_ownertest_fix rc=0 23:59:02-00:10:40, 103_user_release_fix (m installclean && m bacon) rc=0 00:11:17-00:17:31. Steps 100 (rc=1) / 101 (rc=0) = one small module fsck.erofs.static for the GApps companion zip, not ROM builds. No build running at 00:37."
PHONE_NOW: "Last read Sat 2026-12-12 12:35 WIB (recovery log, read-only): phone in TWRP 3.0.2-0 after the owner's own session ~12:00-12:35: Format Data done by her (internal storage empty; her photos/music exist only in the laptop backup sdcard_backup_20261212_0125), an 853,311,716 B vanilla ROM zip installed OK (size = user2 OWNERTEST-NOASSERT; file name not in the log), two GApps zips failed before writing anything (no Google files on /system). NOT booted since. Not touched by Muse since 12:35; power state unknown (she was advised to switch it off before leaving). Before that session it ran user2 OWNERTEST-NOASSERT, Enforcing (installed 00:20, see section 1)."
DEVICE_FACTS: "TWRP 3.0.2-0 (keep); hboot 3.19.0.0000; radio 1.25.21331147A1.06G; firmware 4.19.707.2; CID HTC__044; MID 0P6B11000; kernel 3.4.113; NO SIM inserted (her statement 18:25)"
BUILD_TYPE: "user, test-keys, ro.debuggable=0, lunch lineage_m8-cp2a-user. Two variants from the same tree: RELEASE (no env; no adb key, no usb.config prop) and OWNER-TEST (M8_OWNER_TEST=true: laptop adb key in /product/etc/security/adb_keys + persist.sys.usb.config=adb). Camera shim default ON in both (persist.camera.hal1.camera2shim=true). user build 2 = user build 1 + ONE commit: frameworks/base 2708ad06ffb0 (I91)."
RUNNING_SYSTEM_MATCHES_ZIP: "UNKNOWN since 12:35 (see PHONE_NOW: a vanilla zip of 853,311,716 B was installed by her and never booted). Last proven match: …-m8-user2-OWNERTEST-NOASSERT.zip dddde9f33aa913b77e550cb0aec532c9bf361f82a1a60526c5adfe5a7c94691e (853,311,716 B), installed 00:20. boot.img in all three user2 zips and all three user2-GAPPS zips: 776bd34c8061540c99856edee30af0c2957ade8c5cc91d2c55ac82d0b1e812ea."
FINISH_PLAN: "FINISH_PLAN_20261211.md: scope FROZEN, fixed test list. Checklist at the end of this file: (a) DONE 22:22 on r13; (b) DONE 00:34 on user2 (reopened 23:49 by I91, closed again); (c) GApps pending (package ready, not tested on the phone); (d) rescue in progress (user2 set on the laptop 00:40)."
DECISIONS_OWNER:
  - "18:25 server rental NOT extended (ends Sat 2026-12-12 21:49 WIB). No SIM -> do not work on RIL/SIM."
  - "18:38 / 19:03 fix until truly stable, all features, all bad log lines -> by FINISH_PLAN the deferred items are done AFTER the stable release, not cancelled."
  - "18:58 battery charge limit is NOT in the build: adb-root setting only (echo 80 > /sys/class/power_supply/battery/full_level_dis_batt_chg; recharges at 75%). Not possible on the user build."
  - "19:14-19:31 no choice questions on the M8: pick the safest option and report."
  - "20:02 the final result must be SELinux Enforcing. 20:40 XDA release: vanilla, GApps must install without error, no laptop adb key / personal debug bits in the release zip, camera shim default ON."
  - "20:42 a clean install (data wipe) is allowed ONLY at the final `user` build stage, with /sdcard backed up to the laptop and a report BEFORE the wipe. 22:59 Format Data allowed for that clean install (done 23:09-23:20); microSD/firmware/recovery/other partitions stay off-limits."
  - "21:44 the work dragged all day -> FINISH_PLAN. 22:24 every PROGRESS_LOG entry starts with **SEKARANG:** (what runs now, since when) and **DITUNGGU:** (result awaited + next step); an entry at the START of each step; no gap > 5 min."
CRITICAL_DO_NOT_DO:
  - "Only system/boot of the M8 through TWRP. Never firmware/recovery/hboot/radio/protected partitions. Never flash the build's recovery.img (it is an entry inside every zip; the updater-script does not flash it)."
  - "Announce every reboot/install in PROGRESS_LOG before doing it; install gate first (zip hash laptop = server, updater = system+boot only, battery >= 60%, rollback zip on laptop verified, logs saved)."
  - "TWRP 3.0.2-0 over adb: ONE command per step, each with a timeout. `twrp wipe cache` after `twrp wipe data` hung (23:11-23:22). Never `twrp format data`."
  - "BUILD BUDGET USED UP: r13 + user2 + (her order Sat 12:41) the two GApps-built-in builds 105/106. Her orders Sat 14:34/14:38 added exactly steps 107-110 (user3, section 11), done. NO MORE BUILDS. Server ends Sat 21:49 WIB."
  - "No new fixes outside the FINISH_PLAN list unless a core feature breaks. 3 failed attempts per item -> stop, ESCALATION.md, move on. References first; say when something is a guess."
  - "Charge-limit code must not enter the build or the patch export: commit 58eb756 stays on side branch `m8-chargelimit-unused` of device/htc/msm8974-common."
  - "NEVER publish: the OWNERTEST / OWNERTEST-NOASSERT zips, any NOASSERT zip, the userdebug zips, m8-los24 history, the rescue sets/bundles/patch exports (her laptop adb key is in them). The only publishable zip is …-m8-user2-RELEASE.zip (laptop folder RELEASE_CANDIDATE). The user build 1 RELEASE zip (6fc7861f…5684576f, bug I91) must NOT be published (laptop folder SUPERSEDED_DO_NOT_PUBLISH). Source: only from `m8-publish` (RELEASE_HYGIENE_20261211.md)."
  - "Never open the test app com.android.camera2 on the phone; test only in LineageOS Camera."
  - "Never logcat -c before saving. Never adb kill-server. Laptop: no sleep/shutdown/lock, no alarm/noise without warning her, install nothing, big files never through the VM."
  - "Do not delete: Newtube (io.github.aleixrodriala.arc), her files in /sdcard/Music, her DCIM files (restored 23:40; backup stays on the laptop in sdcard_backup_20261211_2240)."
  - "No Ultra-Legacy-Hippeastrum code, no bacon MediaFire .rar, no rINanDO galaxys2 patches. Allowed references: R11_BRIEF.md."
  - "Server: one build at a time (~/BUILD_QUEUE.md, BUILD_LOCK), never touch evox17 trees, delete nothing."
```

## 1. What the `user` builds are (on top of r13)
| Zip | Step / commits | Checked | State |
|---|---|---|---|
| user2 RELEASE | step 103 (`m installclean && m bacon`), no env. Tree = user build 1 tree + frameworks/base `2708ad06ffb0` (branch `m8-cam3-build`) | coordinator: user, ro.debuggable=0, no adb key, camera shim default true. Bookkeeping 00:39: boot.img 776bd34c…b1e812ea, updater-script da7a3881…f4ed9da2 (= OWNERTEST = user build 1: normal assert, backuptool, system + boot only) | **NEVER booted in this exact form** |
| user2 OWNERTEST (+NOASSERT) | step 102, `M8_OWNER_TEST=true` | boot.img identical to RELEASE (measured); differs from RELEASE by one adb key file + one usb property | NOASSERT one INSTALLED 00:21 without wipe; Newtube/WebView retest passed |
| user (build 1) RELEASE / OWNERTEST (+NOASSERT) | steps 98 / 99. Tree = r13 + release hygiene (m8 `9d2cad6`, msm8974-common `9e07f37`, m8-common `603376f`) + owner-test switch (m8 `8a5e2fe`, msm8974-common `563cffb`, m8-common `bf0c899`) | clean install + fixed test list passed 23:20–23:45 on OWNERTEST-NOASSERT | **HAS BUG I91 — superseded, do not publish, do not reinstall** |

Proven on the phone on **user2** (00:23–00:34, coordinator; installed without wipe, user, Enforcing): boot 41 s; Newtube opens and plays a video without login (state PLAYING, OMX.qcom.video.decoder.avc, position 17.8 s); Jelly browser opens a page with a WebView sandboxed process; system_server pid unchanged (876) the whole time; crash buffer 0; "Unable to create process group … errno: -2" appears only as a logged error; /sdcard connected, 15 files in DCIM/Camera, music present.
Proven on **user build 1**, clean state (23:20–23:49) and NOT repeated on user2 (no second wipe): boot after Format Data in 57 s; Setup Wizard all pages; Aperture saved 2 photos; Bluetooth off→on; Wi-Fi on + scan; Wi-Fi connected to a WPA network with internet (23:49); microSD; sensors listed; USB charging; Gallery video on the hardware overlay; adb by the built-in key.
NOT proven: clean install of user2; the RELEASE zip on any phone; sound by ear, jack, video recording, front vs rear camera, Bluetooth pairing in clean state; GApps. Still from userdebug only (r9–r13): everything else in FEATURE_STATUS tables A–E.

## 2. Issues (detail: ISSUES_20261211.md section "Pembaruan 23:49–00:40", FEATURE_STATUS_20261211.md sections 0 and 0b, REMAINING_ERRORS_20261211.md)
| ID | Issue | Status |
|---|---|---|
| I91 | system_server FATAL "Unable to create process group … errno: -2" when an app starts a WebView sandboxed process (found 23:49 with Newtube on user build 1); framework restart, then /sdcard unreachable until reboot. Cause: kernel 3.4 has no cgroup hierarchy for process groups; ProcessList.java threw for webview/app-zygote children | FIXED-PROVEN on user2: frameworks/base `2708ad06ffb0` (tolerate -ENOENT, log only; own narrower design, LineageOS-UL 927e523 removed the assertion). ALL user build 1 zips affected; probably also r13 and older (not triggered, not proven) |
| I1, I2, I3/E30, I6, I21 | NFC ANR, netmgrd loop, Wi-Fi, battery temp, adb install | FIXED, proven |
| I4, E41, I28/E42 | camera through HAL1 port + camera2-legacy shim | FIXED; photos proven on the clean user build 1 under Enforcing |
| I32, I50 | Newtube bitmap crash; all processes pinned to CPU0 | FIXED, proven (r10 / r11); Newtube PLAYING on r13 and on user2 |
| I17 | SELinux | DONE for the release goal: user build Enforcing from boot, clean install (build 1), on the owner-test variant |
| I87 | Bluetooth crash under Enforcing | FIXED, proven r12, r13, user |
| I31 | video playback | overlay path works on user; real screen not confirmed by eye. Only I86 left |
| I86 | right half green in video screenshots (GPU path only) | OPEN, cause unknown, DEFERRED → XDA known issue |
| I88 | GApps: MindTheGapps 17.0.0-arm Play Services in an EROFS APEX kernel 3.4 cannot mount | OPEN, NOT PASSED: real test 2026-12-12 01:23–01:39 WIB on user2: MindTheGapps installed clean from TWRP 3.0.2-0 (only with two RAM-only helpers: an `unzip -t` shim and a `/dev/block/bootdevice` symlink); companion zip FAILED at its first step (`unzip: invalid zip magic 00000000` — TWRP's BusyBox 1.22 unzip cannot read the stored 135 MB APEX entry), nothing changed by it. Never booted with GApps. Phone put back to vanilla user2 without data wipe. Attempt 3 (fixed companion zip) not done: needs the owner's OK. Logs: laptop `gapps\real_test_20261212\` |
| I89 | user build: no adb root → no 80% charge limit, no dmesg | limit of the variant, not worked on |
| I90 | OWNERTEST-NOASSERT updater-script prints `…:userdebug/test-keys` in its Target line | cosmetic, owner zips only (also user2 NOASSERT); RELEASE zip not affected |
| I47 | /sdcard unreachable after a framework restart | seen again 23:49 as a consequence of I91; DEFERRED |
| tooling | `twrp wipe cache` after `twrp wipe data` hangs on TWRP 3.0.2-0 | note only; one adb command per step with a timeout |
| DEFERRED (FINISH_PLAN) | I30, I40, I41, I43, I47, I29/I45/I13/I14/I15 + cosmetic log spam, RIL/SIM, Bluetooth audio/file transfer, firmware 6.x | not worked on until after the stable release |

## 3. Confirmed by the owner (her words)
Touch + setup + home screen (12:30); speaker + 3.5 mm jack (12:59); both BoomSound speakers (13:00); "kamera mau tuh" (17:29); flash LED lights (18:35). Nothing confirmed by her on r12, r13 or the user builds. She has to do herself: log in to Newtube again.

## 4. Zips
| Zip | sha256 | Role / place on the laptop |
|---|---|---|
| …-m8-user2-RELEASE.zip, 852,104,725 B | 04f187a0197630ec1cbf6c7f8b7cc78a93abc4a9d38eccaa9857240c8a854270 | the ONLY publishable zip; never booted. `…\RELEASE_CANDIDATE\` (+ README.txt), hash verified on the laptop 00:38 |
| …-m8-user2-OWNERTEST-NOASSERT.zip, 853,311,716 B | dddde9f33aa913b77e550cb0aec532c9bf361f82a1a60526c5adfe5a7c94691e | INSTALLED. `…\r4\`. PRIVATE (her adb key) |
| …-m8-user2-OWNERTEST.zip, 853,311,859 B | 5255034d85e437b8ff0d95098fbc2d0eaa4b4d1bac2882c7207a16f6e90d0d67 | same with assert. `…\r4\` (hash verified 00:40). PRIVATE |
| …-m8-user-RELEASE.zip (build 1), 852,042,965 B | 6fc7861ff6ab309561c21d1f653fae6914501f9d6b9686b7f591d5f35684576f | BUG I91 — NOT publishable. Moved to `…\SUPERSEDED_DO_NOT_PUBLISH\`; a copy stays in `…\server_rescue_20261211\user\` |
| …-m8-user-OWNERTEST-NOASSERT.zip (build 1), 853,320,210 B | 31ff0706476fbd74ccd13e4d487cd9e333e9ea9e70d118d09873f68fb3c2bdf5 | BUG I91. `…\r4\`; with assert d034ac14c466815a2d4086094151e43788fd5fcf82c7c1b0abce4eaa22885784 in `…\server_rescue_20261211\user\`. PRIVATE |
| r13-NOASSERT, 865,561,386 B | 0dc8026444873c93870c9435496bb2d340a51310ddf73f2bab70830b064042de | ROLLBACK to userdebug Enforcing (`…\r4\`); with assert 854bdc563f323ea20b9f56ab34bd317b3a94413388cd9159efeeaa7d89a6e54b |
All write only system + boot. Going back from user to a userdebug zip over the current data was not tried. Older zips (r12, r11, r10, r9, r5cam, r4): CHECKPOINT_HISTORY.md.

## 5. Build / tree / rescue
- Server tree `<server>/m8-los24`. user2 state = user state (branch ref `m8-rescue-user`, 32 projects) + frameworks/base HEAD `2708ad06ffb0b328364267fa7a8a4cb9ed229d98` on branch `m8-cam3-build` (measured 00:37: the only project whose HEAD differs from the `user` set; repo status and the build/soong diff are byte-identical to the `user` set). Key file `device/htc/m8/security/adbkey_bringup.pub` is untracked, not in any export.
- SERVER RESCUE (SERVER_RESCUE_20261211.md, section "Tambahan user2"): set `user2` on the laptop `server_rescue_20261211\user2\` = increment on top of the `user` set: 1 patch (frameworks/base 0001), incremental bundle of frameworks/base `a8d551933368..m8-cam3-build` (passes `git bundle verify`), HEADS list, raw manifest snapshot, logs 102 + 103, STATUS copy, zip hash list, script, README; 12 hashes verified on the laptop 00:40 = server. Sets r9, r10, r11, r13, user unchanged. PRIVATE. Full source tree and out/ are NOT saved; a rebuild elsewhere has never been tried.
- Public web folder of the server: the 5 OWNERTEST zip copies were removed 00:41 (originals stay in `~/m8_user/`; all four are on the laptop, hashes verified). Still downloadable there until the rental ends: user2 RELEASE, r9–r13 userdebug zips, rescue sets, the buggy user build 1 RELEASE inside `rescue_user_20261211/`.
- GApps work (steps 100/101, companion zip) is on the laptop `gapps\` and the server `m8-bundle/gapps`; its tool sources are not part of this rescue set.

## 6. Next steps (FINISH_PLAN)
1. (c) GApps: tested 2026-12-12, NOT passed (see I88), phone back on vanilla user2. Open decision for the owner: allow a 3rd try with a corrected companion zip (no ROM build needed), or release vanilla with "GApps not supported". Public web folder cleaned 01:20 WIB (WEB_CLEANUP_20261212.md).
2. (d) rescue anything created after 00:37 to the laptop before Sat 2026-12-12 21:49 WIB; final report as one table.
3. Owed by hand/ear (needs the owner): sound, jack, video recording, Bluetooth pairing, Newtube login.
4. NO MORE BUILDS. If a core feature fails now: stop + ESCALATION.md. Progress entries: PROGRESS_LOG.md.

## 7. Sources published (Sat 2026-12-12 02:24-02:26 WIB, her order 02:16)
All public, checked without login 02:26 (`git ls-remote`, fresh clone of device m8: 0 key lines in history, no `security/` dir).
| Tree path | Repo (fork of TARKZiM, upstream branch `lineage-21.0` untouched) | Branch | Top commit |
|---|---|---|---|
| device/htc/m8 | https://github.com/eiarf/android_device_htc_m8 | lineage-24.0 | 22e84ab66b7a1c4cab43b2b35cd57cb270355115 (history REWRITTEN without `security/adbkey_laptop.pub`; tree = build tree 8a5e2fe, tree hash 6909c401…) |
| device/htc/m8-common | https://github.com/eiarf/android_device_htc_m8-common | lineage-24.0 | bf0c8999f284d20e2fa8a90bf1b86e0bdacaab37 |
| device/htc/msm8974-common | https://github.com/eiarf/android_device_htc_msm8974-common | lineage-24.0 | 563cffb4870fac850f1163070bb111ad909ac6e5 |
| kernel/htc/msm8974 | https://github.com/eiarf/android_kernel_htc_msm8974 | lineage-24.0 | ce1781bcbfc53c72775ccaf4e4acd47f8af65097 |
| vendor/htc (unchanged) | https://github.com/eiarf/proprietary_vendor_htc | lineage-24.0 | 0b4a15c042f8af8c7509906ec92a0c49f291b4ee (= upstream) |
| 28 platform projects, 79 patches + manifests + apply script | https://github.com/eiarf/m8-lineage24-patches | main | b0987b9e989d974221d57889eaa40d37e4c31d3a (first commit) |
Not published: side branch `m8-chargelimit-unused`, `m8-los24` original history of device/htc/m8, rescue sets/bundles, any zip, the 2 uncommitted build/soong server-local changes. Server work dir `<server>/m8_pub/` (bare repos with alternates, bundles); laptop `<laptop work dir>` (bundles + push script + clones).

## 8. GApps follow-up (her orders 02:20 / 02:22, NO phone testing)
- Analysis: `GAPPS_ANALYSIS_20261212.md`. One fix with a basis: **FIX-A** = helper zip `m8_gapps_helper_FIX-A_UNTESTED_20261212.zip`, 290,806 B, sha256 e54001ad8de1871217d73a2846e8d9838cb7952b0e95caed355f0357eeea7150 (flash before AND after MindTheGapps; no ROM change). Server simulation with BusyBox 1.22.1 passed. **UNTESTED ON THE PHONE.**
- No new ROM was built: no ROM-side fix has a basis (apexd/kernel change = blind guess). user2 RELEASE stays the release candidate, untouched.
- Files: VM `release/gapps_fixA/`; laptop `…\GAPPS_FIX_UNTESTED_20261212\FIX-A\` (8 files, hashes = VM); server `~/m8_gapps_fix/` (BusyBox 1.22.1 build + simulation, reproducible from `server_simulation.sh`).
- Morning test plan + way back to vanilla: `GAPPS_TEST_PLAN_20261212.md`. Needs her decisions: data wipe yes/no, and her order per install.
- Patch repo `eiarf/m8-lineage24-patches` main = a1c8a76a80083570e80b1dc9a48dcc81724c9d74 (3 commits: patch set b0987b9, checkpoint 6f5406c, helper scripts + analysis a1c8a76); public copy of this checkpoint is `CHECKPOINT.md` there (serial/paths removed). The helper zip and fsck.erofs binary are NOT in the repo.
- Laptop shutdown ("setelah itu matikan laptop saya") is left to the main agent after its own check.

## 9. ROM with Google built in (her order Sat 2026-12-12 12:41: build on the server, WITHOUT the phone; 12:42: do NOT shut down the laptop)
- Detail + sources + static evidence: `GAPPS_BUILTIN_20261212.md`. Test plan for Sun 13 Dec: `GAPPS_BUILTIN_TEST_PLAN_20261212.md`. **UNTESTED: never booted.**
- Design: official MindTheGapps inline tree `vendor/gapps` @ 68db0aa2 + own layer `vendor/m8-gapps` (59a3d6d) that unpacks the EROFS GMS APEX at build time and installs Play Services as plain `/product/priv-app/PrebuiltGmsCore`; switch `M8_WITH_GAPPS=true` (device/htc/m8 a8fc01c on m8-los24), default off = vanilla unchanged. Nothing else differs from user2.
- Builds: 104 `m nothing` rc=0 12:54; 105 RELEASE+Google rc=0 12:54-13:00; 106 OWNERTEST+Google rc=0 13:01-13:07. No fix round needed.
- Zips, laptop `…\GAPPS_BUILTIN_UNTESTED_20261212\` (hash laptop = server; web copies deleted 13:11):
  - `lineage-24.0-20261212-UNOFFICIAL-m8-user2-GAPPS-RELEASE.zip` 1,156,068,414 B b895cb18b530706b0210fe2988c23dcdb925aea57fc3000bbaca474fc3690154 (assert; no key; publishable only after a phone test and her decision)
  - `…-GAPPS-RELEASE-NOASSERT.zip` 1,156,068,268 B d260ef1ddcda80712d62f93db3544099f91ffd270d8b63984e552ad37b38cf28 (no key; not for publishing)
  - `…-GAPPS-OWNERTEST-NOASSERT.zip` 1,155,801,539 B 6c8160ea9cad89fd8b36e98f6a055bb8bdb5db2f167957dff5f68cf20ee0350d (laptop key + adb at boot; for her phone; NEVER publish)
- Static evidence: vs user2 tree ADDED 39 Google files / REMOVED 0 / CHANGED 7 build.prop (dates only); boot.img in zips = 776bd34c… (same as user2); /system free 96,727,040 B; 0 Google APEX; privileged-permission allowlists 0 missing; all Google native libs armeabi-v7a.
- Rescue: laptop `…\GAPPS_BUILTIN_UNTESTED_20261212\rescue\` + VM `release/gapps_builtin/` (tgz sha256 810781c3…85bdfa9e: layer files, bundle, 2 patches, logs 104-106, file lists, scripts). `vendor/gapps` itself is not rescued (public repo, pinned commit; same files as the MindTheGapps zip in laptop `gapps\`).
- GitHub: `eiarf/m8-lineage24-patches` main = 54e0cb9e3920e6ac69d511903346f8240116741e (adds `gapps_builtin/`: README, Android.bp, m8-gapps.mk, device patch; no Google files/zips/keys; checked from outside 13:12). Device fork not changed at that time (changed 14:13, section 10).
- Next: phone test only with her (Sun 13 Dec), her order per install; way back = `r4\…user2-OWNERTEST-NOASSERT.zip` + Format Data.

## 10. Source push of Sat 2026-12-12 14:08 (her order: push the latest changes + the checkpoint)
- Compared 14:10 the server tree with GitHub for every changed project: the 28 platform projects have the same HEADs as the published patch set (0 new commits); device/htc/m8-common, device/htc/msm8974-common, kernel/htc/msm8974 have the same tree hashes as the forks; vendor/htc unchanged. ONLY difference: device/htc/m8 `a8fc01c` (switch `M8_WITH_GAPPS`, 7 lines in `lineage_m8.mk`). `vendor/m8-gapps` (59a3d6d) was already in the patch repo as `gapps_builtin/` since 13:12.
- Pushed 14:13 without force: https://github.com/eiarf/android_device_htc_m8 `lineage-24.0` = e02c5a465b186796d66294c9ac6c59b2c2cfb837 (one new commit on top of 22e84ab; tree 5605b77f… = the server build tree a8fc01c, byte-identical). Checked from outside 14:14: 0 key lines in the history, no `security/` dir, no binaries.
- Patch repo `eiarf/m8-lineage24-patches` main: public checkpoint + README updated in the same round (commit: see `git log` there).
- Still not published (on purpose): every zip, `vendor/gapps` (Google files), rescue sets/bundles, `m8-los24` original history, side branch `m8-chargelimit-unused`, the 2 uncommitted build/soong server-local changes, CHECKPOINT_HISTORY.md. XDA not posted.
- Server rental ends Sat 2026-12-12 21:49 WIB, not extended: source tree + out/ go with it; a fix after the phone test needs another build machine. Phone test of the Google variant: only with her, Sun 13 Dec.

## 11. `user3` = `user2` + three small fixes (her orders Sat 2026-12-12 14:34 "Jadiin 1 build aja" and 14:38 "langsung build gapps"; built WITHOUT the phone) — UNTESTED
Written 2026-12-12 15:16 WIB (Sat). These orders lift the "NO MORE BUILDS" rule for exactly server steps 107–110; nothing else was built. `user2` is untouched and stays the tested build and the way back.
- Changes (each its own commit, BUILD-TESTED ONLY, NOT TESTED ON A PHONE; detail + sources: USER3_FIXES_20261212.md):
  1. Kernel `drivers/spi/spi_qsd.c` (+7 −3): `msm_spi_pm_resume_runtime()` now checks the result of `get_local_resources()` and stays suspended on failure, as later CAF versions of the driver do. On the m8 GPIO 3 belongs to both spi@f9923000 and the NFC chip, so that call always fails; the old code then disabled clocks it never enabled and took a reference off the shared `gcc_blsp1_ahb_clk`, which is the suspected cause of the once-per-boot "L2 Error" (I75). Strong lead, not proof. I2C code not touched. Published: android_kernel_htc_msm8974 `lineage-24.0` `2f0b4054cfb76e6d2586ab8c0e23f552631d22a5` (same tree as the build; the build tree's own commit id is `70149202`, author line differs).
  2. `frameworks/base` FileIntegrity: skip fs-verity setup when the device has no fs-verity (I15 log noise). Patch `frameworks__base/0014`.
  3. `system/core` libprocessgroup: "Failed to open …/cgroup.procs" with ENOENT logged at DEBUG (part of I14 log noise). Patch `system__core/0007`.
  - NOT changed: Android thermal service (I41) — the device trees have no thermal HAL, adding one is a port, not a referenced small fix. No charge-limit code. Nothing else.
- Builds (all `m installclean && m bacon`, lunch lineage_m8-cp2a-user, no fix round needed): 107 RELEASE rc=0 14:42:14–14:51:21; 108 GAPPS RELEASE rc=0 14:51:26–14:58:04; 109 GAPPS OWNERTEST rc=0 14:58:10–15:04:45; 110 OWNERTEST rc=0 15:04:52–15:14:43.
- Zips (name, bytes, sha256):
  - `lineage-24.0-20261212-UNOFFICIAL-m8-user3-RELEASE.zip` 852,044,573 `4e4d48c27e4de64f6f48a3f9408a159457a36b9aac03db0cfa5a9de516dca258`
  - `…-user3-RELEASE-NOASSERT.zip` 852,044,427 `c5374ddb2577bc01349a606c3314ab778d72290ac24f82b7ee5c05ceac16ae14`
  - `…-user3-OWNERTEST-NOASSERT.zip` 853,313,377 `74af94cd277d40506a25cfad7fa16472147626cad1537da7cd3abdeb80282985` (owner's adb key inside — never publish)
  - `…-user3-GAPPS-RELEASE.zip` 1,156,018,864 `ab385759cd8915e2e023e7cea4ec75c34ed3cd94c4cc7e649a9eacc173c2b492`
  - `…-user3-GAPPS-RELEASE-NOASSERT.zip` 1,156,018,718 `89a8cf6420c3bedd52e27f1a4991f64a0bdaa9026a47a67f8496ebc5d4cb9577`
  - `…-user3-GAPPS-OWNERTEST-NOASSERT.zip` 1,155,803,079 `83c7966bb11c7310bd3bc8a794faf6c3f94e7108690a427ce3b0ecb1c91cbe1d` (owner's adb key inside — never publish)
- Static checks (build server only): against the matching user2 file lists 0 files added, 0 removed in the RELEASE variants (OWNERTEST: +1 = the adb key file, plus the usb property); 48 files changed = build dates/props, `services.jar` and the boot-time compiled code that depends on it, `libprocessgroup.so` (system + vendor), and three more (`apex/com.android.adbd.apex`, `bin/snapuserd`, `product/etc/build-manifest.xml`; why these changed was not examined — presumably they embed libprocessgroup or the build date). boot.img is the same in all four builds: sha256 `03d9c58a817e6e6950787ed6e175c50eab1a0f3ff67e4005615bad464965608d`, 10,956,800 B (limit 16,777,216 B); against user2's boot.img (`776bd34c…b1e812ea`, 10,958,848 B) only the kernel differs (5,854,176 vs 5,855,776 B); ramdisk, device tree and kernel command line are byte-identical. /system free: vanilla 846,077,952 B, Google 96,727,040 B. RELEASE zips: no adb key, no usb adb property, ro.build.type=user. The builds' own SELinux and VINTF checks passed (builds completed).
- NOT proven: that any of the six zips boots; that the L2 Error line is gone; that NFC / sensors / touch / speakers / camera are unaffected by the kernel change; that the log lines are actually quieter; everything already unproven for the Google variant (section 9).
- Next: joint phone test Sun 2026-12-13 (USER3_TEST_PLAN_20261212.md). The build server ends Sat 21:49 WIB; any fix after the test needs another build machine. NO MORE BUILDS beyond 107–110.

## Daftar centang selesai (FINISH_PLAN_20261211.md, disalin 2026-12-11 21:58 WIB)
- [x] (a) boot Enforcing userdebug + daftar uji tetap + 0 crash 10 menit — SELESAI 22:22 WIB di r13 (sha256 0dc80264…064042de, boot acdf5f5e…); belum diuji tangan: suara didengar, jack, rekam video
- [x] (b) build user + instal bersih + daftar uji — SELESAI 00:34 WIB Sabtu 2026-12-12 di `user2` (varian uji user2, sha256 dddde9f3…7c94691e; varian rilis 04f187a0…8a854270 belum pernah di-boot). Riwayat: selesai 23:45 di build `user` 1, dibuka lagi 23:49 (I91: Newtube/WebView menjatuhkan sistem), ditutup lagi sesudah perbaikan. Instal bersih + daftar uji penuh lulus di build `user` 1; di `user2` hanya Newtube/WebView + cek dasar yang diulang (tanpa wipe kedua). Belum diuji: suara, jack, rekam video, pairing Bluetooth
- [ ] (c) GApps: DIUJI 2026-12-12 01:23–01:39, BELUM LULUS — paket Google asli terpasang, zip pendamping gagal di TWRP lama (alat unzip), tidak pernah menyala dengan Google; HP kembali vanilla user2 tanpa hapus data; percobaan ke-3 menunggu izin the owner
- [ ] (d) semua diselamatkan ke laptop sebelum server habis 2026-12-12 21:49 WIB — SEDANG BERJALAN (r9, r10, r11, r13, `user`: sudah; set `user2` + zip RILIS user2 + zip uji user2: sudah di laptop, hash cocok 00:38–00:40; log uji GApps di laptop `gapps\real_test_20261212\` 01:41; folder web dibersihkan 01:20, 492 berkas, semua terbukti ada di laptop)
Daftar uji tetap: boot, layar/sentuh, Wi-Fi+internet, suara speaker+jack, kamera foto depan/belakang + video, putar video Galeri, Newtube, Bluetooth nyala+pairing, sensor utama, microSD, adb, isi daya.
