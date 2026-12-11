set -u
BBD=~/m8_gapps_fix/bb/busybox-1.22.1; W=~/m8_gapps_fix; cd $BBD
if [ $(./busybox --list | wc -l) -lt 50 ]; then
  for o in DATE RDATE; do sed -i "s/^CONFIG_$o=y/# CONFIG_$o is not set/" .config; done
  yes "" | make oldconfig >/dev/null 2>&1; make -j32 2>&1 | grep -E "ld returned|undefined" | head -5
fi
./busybox | head -1; echo "applets: $(./busybox --list | wc -l)"
rm -rf $W/bbpath && mkdir -p $W/bbpath && for a in $(./busybox --list); do ln -s $BBD/busybox $W/bbpath/$a; done
# build zip
rm -rf $W/fixA && mkdir -p $W/fixA/z/META-INF/com/google/android && cd $W/fixA && tar xzf $W/fixA_src.tgz
cp ~/m8-bundle/gapps/src/fsck.erofs . ; sha256sum fsck.erofs
cp update-binary updater-script z/META-INF/com/google/android/; cp convert.sh fsck.erofs NOTICE.txt external_erofs-utils__static-fsck.patch z/
( cd z && chmod 755 convert.sh fsck.erofs META-INF/com/google/android/update-binary && rm -f ../m8_gapps_helper_FIX-A_UNTESTED_20261212.zip && TZ=UTC zip -q -X -r ../m8_gapps_helper_FIX-A_UNTESTED_20261212.zip META-INF convert.sh fsck.erofs NOTICE.txt external_erofs-utils__static-fsck.patch )
ls -l m8_gapps_helper_FIX-A_UNTESTED_20261212.zip; sha256sum m8_gapps_helper_FIX-A_UNTESTED_20261212.zip
Z=$W/fixA/m8_gapps_helper_FIX-A_UNTESTED_20261212.zip
echo "--- old-unzip checks on our zip (BusyBox 1.22.1 only on PATH)"
env -i PATH=$W/bbpath sh -c "unzip -t $Z >/dev/null 2>&1; echo unzip-t-rc=\$?; rm -rf $W/fixA/u; mkdir $W/fixA/u; unzip -o $Z convert.sh fsck.erofs -d $W/fixA/u >/dev/null; echo unpack-rc=\$?; unzip -p $Z > /dev/null; echo unzip-p-all-rc=\$?"
cmp $W/fixA/u/fsck.erofs fsck.erofs && cmp $W/fixA/u/convert.sh convert.sh && echo unpacked-identical
echo "--- wrapper test on MindTheGapps zip"
mkdir -p $W/fixA/sbin; cat > $W/fixA/sbin/unzip <<WRAP
#!$W/bbpath/sh
if [ "\$1" = "-t" ]; then shift; exec $BBD/busybox unzip -p "\$@" > /dev/null; fi
exec $BBD/busybox unzip "\$@"
WRAP
chmod 755 $W/fixA/sbin/unzip
env -i PATH=$W/fixA/sbin:$W/bbpath sh -c "unzip -t ~/m8_gapps_ref/MindTheGapps-17.0.0-arm-20261127_104200.zip; echo MTG-unzip-t-rc=\$?"
echo "--- convert.sh v2 simulation (BusyBox 1.22.1 sh + applets only; ARM fsck.erofs under qemu)"
SIM=$W/fixA/sim; chmod -R u+w $SIM 2>/dev/null; rm -rf $SIM; mkdir -p $SIM/system; cp -a ~/m8_gapps_ref/mtg/system/. $SIM/system/ 
ls ~/m8_gapps_ref/mtg | head -20
[ -f $SIM/system/build.prop ] || echo "ro.build.version.sdk=37" > $SIM/system/build.prop
find $SIM -name "30-gapps.sh" | head -2; find ~/m8_gapps_ref/sim -maxdepth 3 -name "30-gapps.sh" | head -2
cat > $W/fixA/fsckwrap <<Q
#!/bin/sh
exec /usr/bin/strace -f -o /dev/null -e trace=set_tid_address,gettid,getpid -e inject=set_tid_address,gettid,getpid:retval=4242 /usr/bin/qemu-arm-static $W/fixA/fsck.erofs "\$@"
Q
chmod 755 $W/fixA/fsckwrap; mkdir -p $W/fixA/tmp
env -i PATH=$W/bbpath APEXFIX_FORCE=1 sh $W/fixA/convert.sh $SIM/system $W/fixA/fsckwrap $W/fixA/tmp; echo convert-rc=$?
sha256sum $SIM/system/product/priv-app/PrebuiltGmsCore/PrebuiltGmsCore.apk; ls $SIM/system/product/apex 2>&1; ls $SIM/system/product/etc/permissions $SIM/system/product/etc/sysconfig | grep -i -E "gmssystem|allowed_apex"; ls -a $SIM/system/product | head -12
env -i PATH=$W/bbpath APEXFIX_FORCE=1 sh $W/fixA/convert.sh $SIM/system $W/fixA/fsckwrap $W/fixA/tmp; echo second-run-rc=$?
