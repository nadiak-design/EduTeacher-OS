# Known Issues - EduTeacher OS 26.04 LTS
Dokumen ini mencatat beberapa kendala teknis yang ditemukan selama proses pengembangan dan remastering EduTeacher OS beserta penanganannya.

## 1. Kendala Penambahan Paket
**Kendala:** Beberapa paket aplikasi mengalami kendala saat proses instalasi melalui repository APT.
**Penanganan:** Memeriksa ketersediaan paket pada repository, dependensi yang dibutuhkan, serta menyesuaikan metode instalasi dengan sumber paket yang tersedia.

## 2. Plymouth Tidak Tampil saat Booting
**Kendala:** Tema Plymouth yang telah ditambahkan tidak tampil ketika sistem melakukan booting dan sistem langsung masuk ke desktop.
**Penanganan:** Memeriksa konfigurasi tema Plymouth, pengaturan boot, serta pembaruan initramfs agar tema dapat dimuat selama proses booting.

## 3. Keterbatasan Kapasitas Penyimpanan Virtual
**Kendala:** Kapasitas partisi sistem virtual tidak mencukupi selama proses remastering dan instalasi aplikasi.
**Penanganan:** Melakukan penyesuaian kapasitas disk virtual dan memeriksa kembali partisi menggunakan GParted.

## 4. Kendala Integrasi dan Pengujian VirtualBox
**Kendala:** Beberapa konfigurasi dan komponen grafis memerlukan penyesuaian agar dapat berjalan sesuai lingkungan VirtualBox.
**Penanganan:** Memeriksa konfigurasi modul grafis, initramfs, dan pengaturan mesin virtual selama proses pengujian.