#!/sbin/sh
# m8 GMS APEX -> plain priv-app converter, v2 (LineageOS 24 / kernel 3.4 without EROFS)
# Usage: convert.sh <SYSTEM_OUT> <path-to-fsck.erofs> [TMPDIR]
#   SYSTEM_OUT = directory that holds build.prop, product/, system_ext/ (e.g. /mnt/system/system)
# Runs AFTER MindTheGapps 17 was installed. Contains no Google files: it only re-arranges
# what the official package already put on /system.
# v2: the payload is read straight out of the APEX with `fsck.erofs --offset` (no unzip, no 135 MB
#     temporary copy). v1 died in TWRP 3.0.2-0 because its old BusyBox unzip cannot read an APEX.
# Exit codes: 0 done / nothing to do, 1 error (system left as it was).
S="$1"; FSCK="$2"; T="${3:-/tmp}"
say() { echo "apexfix: $*"; }
X="$S/product/.gms_x"
die() { say "ERROR: $*"; rm -rf "$X"; exit 1; }

[ -r "$S/build.prop" ] || die "no build.prop in $S"
[ -x "$FSCK" ] || die "fsck.erofs not executable: $FSCK"
APEX=$(ls "$S"/product/apex/com.google.android.gmssystem*.apex 2>/dev/null | head -n1)
if [ -z "$APEX" ]; then say "no GMS APEX in product/apex - nothing to do"; exit 0; fi
if [ -z "$APEXFIX_FORCE" ] && grep -qw erofs /proc/filesystems 2>/dev/null; then
  say "this kernel supports EROFS - APEX left alone"; exit 0
fi
[ -e "$S/product/priv-app/PrebuiltGmsCore" ] && die "product/priv-app/PrebuiltGmsCore already exists"

# 1. space: the APK (~200 MB) is written while the APEX (~135 MB) is still there
FREE_KB=$(df -k "$S" | tail -n1 | tr -s ' ' | cut -d' ' -f4)
NEED_KB=${APEXFIX_NEED_KB:-215000}
case "$FREE_KB" in ''|*[!0-9]*) say "WARNING: could not read free space, continuing" ;;
  *) [ "$FREE_KB" -ge "$NEED_KB" ] || die "not enough space on system: free ${FREE_KB}K < ${NEED_KB}K" ;;
esac

# 2. extract. An APEX stores its payload uncompressed and 4096-aligned; in this package it starts
#    at byte 8192. Other aligned offsets are tried in case a later package differs.
OK=""
for OFF in 8192 4096 12288 16384 20480 24576 28672 32768; do
  rm -rf "$X"
  if "$FSCK" --offset=$OFF --extract="$X" "$APEX" >"$T/apexfix_fsck.log" 2>&1; then
    APK=$(ls "$X"/priv-app/*/*.apk 2>/dev/null | head -n1)
    if [ -n "$APK" ]; then OK=$OFF; break; fi
  fi
done
if [ -z "$OK" ]; then
  say "fsck.erofs said: $(tail -n 3 "$T/apexfix_fsck.log" | tr '\n' ' ')"
  die "could not extract the payload (APEX untouched)"
fi
say "payload found at offset $OK"

# 3. place the files
mkdir -p "$S/product/priv-app/PrebuiltGmsCore" "$S/product/etc/permissions" "$S/product/etc/sysconfig"
mv "$APK" "$S/product/priv-app/PrebuiltGmsCore/PrebuiltGmsCore.apk" || { rm -rf "$S/product/priv-app/PrebuiltGmsCore"; die "cannot place the APK"; }
NEW="product/priv-app/PrebuiltGmsCore/PrebuiltGmsCore.apk"
for d in permissions sysconfig; do
  for f in "$X"/etc/$d/*.xml; do
    [ -f "$f" ] || continue
    b=$(basename "$f"); mv "$f" "$S/product/etc/$d/$b"; NEW="$NEW product/etc/$d/$b"
  done
done
rm -rf "$X"
# only now remove the APEX. Play must not try to stage a newer GMS APEX either:
# this kernel has neither EROFS nor dm-verity
rm -f "$APEX"
OLD_SYSCFG="product/etc/sysconfig/allowed_apex_com.google.android.gmssystem.xml"
rm -f "$S/$OLD_SYSCFG"
chmod 755 "$S/product/priv-app/PrebuiltGmsCore"
chown 0:0 "$S/product/priv-app/PrebuiltGmsCore" 2>/dev/null
for f in $NEW; do
  chmod 644 "$S/$f"; chown 0:0 "$S/$f" 2>/dev/null
  chcon u:object_r:system_file:s0 "$S/$f" 2>/dev/null
done
chcon u:object_r:system_file:s0 "$S/product/priv-app/PrebuiltGmsCore" 2>/dev/null
LBL=$(ls -Zd "$S/product/priv-app/PrebuiltGmsCore" "$S/product/priv-app/PrebuiltGmsCore/PrebuiltGmsCore.apk" 2>/dev/null | tr '\n' ' ')
say "labels: ${LBL:-unknown (ls -Z not supported)}"
case "$LBL" in *system_file*) ;; *) say "WARNING: could not confirm label system_file - check before rebooting" ;; esac

# 4. keep the addon.d list in step, so a ROM update restores the new layout
AD="$S/addon.d/30-gapps.sh"
if [ -f "$AD" ]; then
  REL_APEX="product/apex/$(basename "$APEX")"
  grep -v -e "^$REL_APEX\$" -e "^$OLD_SYSCFG\$" "$AD" > "$T/30-gapps.sh.new"
  : > "$T/30-gapps.sh.out"
  while IFS= read -r line; do
    echo "$line" >> "$T/30-gapps.sh.out"
    if [ "$line" = "cat <<EOF" ]; then for f in $NEW; do echo "$f" >> "$T/30-gapps.sh.out"; done; fi
  done < "$T/30-gapps.sh.new"
  cat "$T/30-gapps.sh.out" > "$AD"
  rm -f "$T/30-gapps.sh.new" "$T/30-gapps.sh.out"
else
  say "WARNING: $AD not found - GApps will not survive a ROM update"
fi
say "done: GMS is now $NEW"
exit 0
