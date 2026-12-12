# Optional variant: Google apps built into the ROM (UNTESTED)

**Status: built on the build server on 2026-12-12, never booted on a phone.** Everything below is checked statically only.

This directory holds only the integration recipe (two build files and one device-tree patch).
**No Google file, no ROM zip and no key is stored here.** The Google apps come from the official
MindTheGapps tree, which you fetch yourself.

## Why this exists
MindTheGapps 17.0.0 for 32-bit ARM ships Google Play Services inside an APEX whose payload is an
EROFS image. The M8's 3.4 kernel cannot mount EROFS, so the flashable GApps zip leaves Play Services
unusable. Here the same APEX is unpacked on the build host (`fsck.erofs`) and Play Services is installed
as an ordinary privileged app in `/product/priv-app/PrebuiltGmsCore/`, together with its two XML files.
Everything else is the unchanged MindTheGapps package list.

## How to build
1. Set up the tree as described in the top-level README of this repository.
2. Fetch MindTheGapps (pinned to the commit of `MindTheGapps-17.0.0-arm-20261127_104200`):
   ```
   git clone https://github.com/MindTheGapps/vendor_gapps vendor/gapps
   git -C vendor/gapps checkout 68db0aa20f6f5304f1c0689f447a9f76842f9f5d
   ```
3. `mkdir -p vendor/m8-gapps && cp gapps_builtin/vendor_m8-gapps/* vendor/m8-gapps/`
4. `device/htc/m8`: nothing to do if you use the fork's `lineage-24.0` branch at or after commit
   `e02c5a465b186796d66294c9ac6c59b2c2cfb837`, which already has the switch (one
   `ifeq ($(M8_WITH_GAPPS),true)` block in `lineage_m8.mk`). On an older checkout:
   `git am device_htc_m8__0001-optional-variant-with-Google-apps-built-in.patch`.
5. `export M8_WITH_GAPPS=true`, then `lunch lineage_m8-cp2a-user` and `m bacon`.
   Without the variable the build is the vanilla ROM, unchanged.

## What was checked (build server only)
- Build passes; `/system` image fits the 2,818,572,288-byte partition with 96,727,040 bytes free.
- Compared with the vanilla `user2` build: 39 files added (all from MindTheGapps), none removed, only the
  `build.prop` dates changed; `boot.img` is byte-identical.
- No Google APEX in the image; every privileged platform permission requested by the Google priv-apps is in
  an allowlist (0 missing); all native libraries in the Google APKs are `armeabi-v7a`.

## Not known
- Whether it boots, whether Play Services runs on kernel 3.4 with SELinux Enforcing, setup wizard,
  sign-in, Play Store, Play Integrity. No report of Android 17 GApps on a 3.x kernel was found.

Credits: MindTheGapps (https://github.com/MindTheGapps/vendor_gapps). The idea of placing the extracted
`PrebuiltGmsCoreVic` in `/product` follows the LineageOS 24 Galaxy A80 thread on XDA
(https://xdaforums.com/t/rom-17-0-unofficial-r1q-lineageos-24-0-with-gapps-for-samsung-galaxy-a80-stable.4810853/post-90843205).
