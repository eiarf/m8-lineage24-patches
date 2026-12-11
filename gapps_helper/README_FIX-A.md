# FIX-A — zip pembantu GApps untuk HTC One M8 (BELUM DIUJI DI HP)

Berkas: `m8_gapps_helper_FIX-A_UNTESTED_20261212.zip` (290.806 B)
sha256 `e54001ad8de1871217d73a2846e8d9838cb7952b0e95caed355f0357eeea7150`
Dibuat Sabtu 2026-12-12 02:35 WIB. Tidak berisi berkas Google. ROM tidak diubah (tetap user2).

## Idenya
Semalam ada 3 batu sandungan, semuanya karena TWRP 3.0.2-0 dan kernel 3.4 sudah tua:
1. TWRP tidak punya penunjuk `bootdevice` → pemasang MindTheGapps tidak menemukan partisi system.
2. `unzip` TWRP tidak kenal perintah uji (`-t`) → pemasang MindTheGapps berhenti.
3. Play Services dibungkus dalam berkas APEX berformat EROFS yang tidak bisa dibuka kernel 3.4, dan
   `unzip` lama juga gagal membacanya → zip pendamping versi lama berhenti.
Zip ini mengurus ketiganya. Untuk nomor 3 ia sekarang membaca isi APEX langsung (tanpa unzip).

## Urutan pasang (di TWRP, tanpa reboot di antaranya)
1. ROM `…-m8-user2-…zip` (kalau belum terpasang).
2. `m8_gapps_helper_FIX-A_UNTESTED_20261212.zip` → layar: "Step 1 of 2 done".
3. `MindTheGapps-17.0.0-arm-20261127_104200.zip` → layar: "Done!".
4. `m8_gapps_helper_FIX-A_UNTESTED_20261212.zip` SEKALI LAGI → layar: "apexfix: done: GMS is now product/priv-app/…".
5. Kalau ROM sudah pernah menyala: Wipe data (aturan LineageOS: GApps harus masuk sebelum boot pertama). Lalu reboot.

## Yang diharapkan
HP menyala, Setup Wizard Google muncul, Play Store bisa dibuka dan login.

## Yang sudah terbukti (di server, bukan di HP)
- Dengan BusyBox 1.22.1 (versi yang sama dengan TWRP): zip ini bisa dibuka; pembungkus `unzip -t` membuat uji zip MindTheGapps lulus (tanpa pembungkus: gagal).
- `convert.sh` dijalankan hanya dengan alat BusyBox 1.22.1 + `fsck.erofs` ARM (lewat emulator): APK Play Services keluar utuh
  (sha256 `caf8489fed3ebad703cd4cf7c793da044acb06b6d1c0036113dd8d67b9f66d7e`, sama dengan isi APEX), APEX terhapus, daftar addon.d diperbarui, dijalankan 2x aman.
- Sebab kegagalan semalam ditiru: `unzip -p <apex> apex_payload.img` BusyBox 1.22.1 berakhir dengan error (di server: "zip flags 1 and 8 are not supported"; di HP pesannya "invalid zip magic" — BusyBox TWRP sedikit berbeda, pesan persisnya tidak tertiru).

## Yang BELUM terbukti / risiko
- Belum pernah dijalankan di HP: mount, tautan `bootdevice`, penggantian `/sbin/unzip` dari dalam zip (semalam dilakukan lewat adb, berhasil).
- Belum pernah ada yang melihat Play Services jalan sebagai aplikasi biasa di Android 17 pada kernel 3.4. Bisa saja menyala tapi Play Services crash.
- Label SELinux berkas baru: skrip mencoba `chcon`; kalau TWRP lama tidak bisa, label ikut folder induk (seharusnya `system_file`). Diperiksa saat uji.
- Kalau gagal di tengah: zip berhenti sebelum menghapus APEX. Cara kembali: pasang ulang zip ROM user2 (menulis ulang seluruh system), lihat TEST_PLAN.
