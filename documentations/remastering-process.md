# Proses Remastering EduTeacher OS 26.04 LTS

## 1. Persiapan Distro Dasar
Proses remastering dimulai dengan menggunakan Ubuntu 26.04 LTS (Resolute) sebagai distro dasar. File ISO Ubuntu dimasukkan ke aplikasi Cubic untuk membuka dan menyesuaikan sistem operasi sesuai kebutuhan EduTeacher OS.

## 2. Kustomisasi Identitas Distro
Melakukan perubahan identitas sistem melalui berkas `/etc/os-release`, `/etc/issue`, dan `/etc/issue.net`. Penyesuaian meliputi nama distribusi, versi sistem operasi, serta pesan identitas agar menampilkan EduTeacher OS 26.04 LTS. Selain itu, dilakukan penggantian wallpaper dan logo distro.

## 3. Instalasi Desktop Environment dan Kustomisasi Tampilan
Menggunakan Cinnamon sebagai lingkungan desktop utama. Tampilan desktop disesuaikan dengan konsep modern dan minimalis. Kustomisasi juga dilakukan dengan membersihkan ikon yang tidak diperlukan serta menambahkan Plank Dock sebagai tempat pintasan aplikasi.

## 4. Konfigurasi Plank Dock
Melakukan konfigurasi Plank melalui dconf untuk mengatur tampilan dock, transparansi, dan animasi pembesaran ikon sebesar 165%. Dock dilengkapi pintasan aplikasi pendukung kegiatan guru, seperti Firefox, LibreOffice, OpenBoard, KAlgebra, dan Asisten AI Guru.

## 5. Manajemen Paket Aplikasi
Melakukan penambahan 10 paket aplikasi pendukung produktivitas dan pembelajaran guru serta penghapusan 7 paket bawaan yang dinilai tidak relevan dengan kebutuhan EduTeacher OS. Paket yang ditambahkan dan dihapus didokumentasikan dalam berkas terpisah.

## 6. Integrasi Asisten AI Guru
Mengintegrasikan layanan Gemini sebagai Asisten AI Guru melalui peramban GNOME Web (`epiphany-browser`). Dibuat peluncur khusus bernama `rpp-generator-ai.desktop` yang menjalankan Gemini dalam mode aplikasi mandiri atau chromeless, sehingga dapat dibuka tanpa bilah alamat peramban.

## 7. Kustomisasi Boot Splash Screen Plymouth
Membuat tema Plymouth khusus EduTeacher OS dengan menggunakan logo transparan dan animasi bilah pemuatan. Tema ditempatkan pada direktori `/usr/share/plymouth/themes/eduteacher/` untuk menampilkan identitas distro selama proses booting.

## 8. Konfigurasi Modul Grafis dan Initramfs
Menambahkan modul `vboxvideo`, `drm_kms_helper`, dan `fbcon` ke dalam berkas `/etc/initramfs-tools/modules`. Setelah penambahan modul, dilakukan pembaruan initramfs agar dukungan grafis dapat digunakan selama proses booting, khususnya pada lingkungan VirtualBox.

## 9. Konfigurasi Zona Waktu dan GRUB
Melakukan penyesuaian parameter boot pada berkas `boot/grub/grub.cfg` dan `boot/grub/loopback.cfg` dengan menambahkan parameter `tz=Asia/Jakarta`. Pengaturan ini bertujuan agar sistem Live Boot menggunakan zona waktu Indonesia Barat (WIB).

## 10. Konfigurasi Kebijakan Polkit
Menambahkan aturan PolicyKit melalui berkas `49-nopasswd-live.rules` untuk mengurangi kemunculan dialog permintaan autentikasi pada sesi Live. Konfigurasi ini diterapkan sebagai bagian dari penyesuaian pengalaman penggunaan sistem.

## 11. Pembuatan File ISO
Setelah seluruh penyesuaian sistem selesai dilakukan, proses dilanjutkan dengan membangun kembali sistem menggunakan Cubic. Seluruh komponen dan konfigurasi yang telah diterapkan dikemas menjadi file ISO EduTeacher OS 26.04 LTS.

## 12. Pengujian Sistem
File ISO hasil remastering diuji menggunakan VirtualBox. Pengujian dilakukan untuk memeriksa proses booting, tampilan desktop Cinnamon, fungsi Plank Dock, akses Asisten AI Guru, tema Plymouth, serta aplikasi dan konfigurasi sistem yang telah ditambahkan.
