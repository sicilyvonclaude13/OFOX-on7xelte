# OFOX-on7xelte

OrangeFox 12.1 (`R12.0` Unofficial) custom recovery builds for **Samsung Galaxy J7 Prime (`on7xelte`)**.

> **Catatan:** Build ini telah lolos verifikasi ukuran/header image (`imginfo`), arsip Odin (`tar`), dan integritas zip (`unzip -tq`), tetapi **belum diuji boot di perangkat fisik**. Gunakan dengan risiko sendiri dan pastikan memiliki backup terlebih dahulu.

## Unduhan Terbaru (`fox-12.1-20261226`)

- **Recovery image (`.img`, ~29 MB):** [OrangeFox-on7xelte-12.1.img](https://github.com/sicilyvonclaude13/OFOX-on7xelte/raw/main/builds/fox-12.1-20261226/OrangeFox-on7xelte-12.1.img)
- **Odin package (`.tar`, ~29 MB):** [OrangeFox-on7xelte-12.1.tar](https://github.com/sicilyvonclaude13/OFOX-on7xelte/raw/main/builds/fox-12.1-20261226/OrangeFox-on7xelte-12.1.tar)
- **Recovery installer (`.zip`, ~61 MB):** [OrangeFox-R12.0-Unofficial-on7xelte.zip](https://github.com/sicilyvonclaude13/OFOX-on7xelte/raw/main/builds/fox-12.1-20261226/OrangeFox-R12.0-Unofficial-on7xelte.zip)
- **MD5 (`.zip.md5`):** [OrangeFox-R12.0-Unofficial-on7xelte.zip.md5](https://github.com/sicilyvonclaude13/OFOX-on7xelte/raw/main/builds/fox-12.1-20261226/OrangeFox-R12.0-Unofficial-on7xelte.zip.md5)
- **SHA-256 Checksums:** [sha256sums.txt](https://github.com/sicilyvonclaude13/OFOX-on7xelte/raw/main/builds/fox-12.1-20261226/sha256sums.txt)

## Cara Flash
- **Via Odin (Download Mode):** flash `OrangeFox-on7xelte-12.1.tar` di slot `AP`. Nonaktifkan *Auto Reboot*, lalu langsung masuk ke recovery (`Vol Up + Home + Power`) agar tidak tertimpa stock recovery.
- **Via TWRP / OrangeFox sebelumnya:** flash `OrangeFox-R12.0-Unofficial-on7xelte.zip` dari menu Install.

## Sumber & Revisi Build
- Device tree: [`Exynos7870-Revived-Beta/android_device_samsung_on7xelte`](https://github.com/Exynos7870-Revived-Beta/android_device_samsung_on7xelte) branch `fox_12.1` (`b467890`, 2026-12-13)
- Kernel: [`Exynos7870-Revived-Beta/android_kernel_samsung_exynos7870`](https://github.com/Exynos7870-Revived-Beta/android_kernel_samsung_exynos7870) branch `twrp-12.1` (`4ee5b2ee`, 2026-12-24 — mencakup perbaikan deteksi SD card `on7xelte`, guard touchscreen `synaptics_dsx2`, `audit=0`, dan backport `MADV_WIPEONFORK`)
- OrangeFox recovery: `https://gitlab.com/OrangeFox/bootable/Recovery.git` branch `fox_12.1` (`8d3349a`, 2026-12-11)
- OrangeFox vendor: `https://gitlab.com/OrangeFox/vendor/recovery.git` branch `main` (`1998cfc`, 2026-11-12)

## Penyesuaian Build
- Menerapkan patch `0002-partitionmanager-Use-_exit-in-child-decrypt-process.patch` dan `0003-mtp-Fix-date-properties-type.patch` dari device tree.
- Memangkas font ekstra pada theme (hanya menyisakan `Roboto-Regular.ttf`, `Roboto-Medium.ttf`, `DroidSansMono.ttf`), mengikuti konfigurasi CI `Exynos7870-Revived-Beta/Releases`.
- Menambahkan `export FOX_REMOVE_ZIP_BINARY=1` (selaras dengan `TW_EXCLUDE_ZIP := true` di `BoardConfig.mk`) agar ramdisk LZMA berada di bawah batas 14 MiB Samsung `sboot` (`14,680,064` byte) dengan tetap mempertahankan `bash` dan fitur OrangeFox lainnya.
- Script build disimpan di [`build-scripts/run_fox_build.sh`](build-scripts/run_fox_build.sh).

## Info Image (`imginfo`)
```text
boot image header v0, page size 2048
kernel         15151528 @ 2048       load 0x10008000
ramdisk        14637713 @ 15155200   load 0x11000000, lzma  (42,351 B di bawah batas sboot 14 MiB)
second                0 @ 29794304
dt               370688 @ 29794304
total          30164992 (0x1cc4800)  (9,680,896 B ruang sisa dari partisi 39,845,888 B)
```

## SHA-256 Checksums
```text
1ec2c3ea58361b9b67718eeb33c07f631181d2cb806f1130485ea971a4580016  OrangeFox-on7xelte-12.1.img
446912633c42355efd2a9b924681e83120f2029323efd32f5f5309454020a959  OrangeFox-on7xelte-12.1.tar
a928520c8c2b2559be596da38e6e02345d2df9037511ed67b1d19d0767549743  OrangeFox-R12.0-Unofficial-on7xelte.zip
6ba80f5fbead90ec55ee751f7dceee46dc9e1a95b80f9f335cac6a6e23d0054b  OrangeFox-R12.0-Unofficial-on7xelte.zip.md5
```
