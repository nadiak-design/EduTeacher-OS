# Konfigurasi Sistem EduTeacher OS 26.04 LTS
Dokumen ini menjelaskan konfigurasi sistem yang diterapkan selama proses pengembangan EduTeacher OS menggunakan Cubic dengan basis Ubuntu 26.04 LTS.

## 1. Identitas Distribusi
Identitas sistem disesuaikan melalui beberapa berkas berikut:
- `/etc/os-release`: Mengatur informasi nama distribusi, versi, dan identitas sistem operasi.
- `/etc/issue`: Mengatur pesan identitas yang ditampilkan pada terminal lokal.
- `/etc/issue.net`: Menyediakan pesan identitas untuk login jaringan apabila fitur tersebut dikonfigurasi.

Identitas distribusi disesuaikan menjadi EduTeacher OS 26.04 LTS.

## 2. Konfigurasi Desktop dan Plank Dock
Plank digunakan sebagai dock untuk mempermudah akses aplikasi. Konfigurasi desktop mencakup:
- Pengaturan autostart Plank agar dock berjalan otomatis.
- Penggunaan dconf untuk menerapkan konfigurasi desktop.
- Pengaturan animasi pembesaran ikon (*zoom*) sebesar 165%.
- Penambahan pintasan aplikasi pendukung kegiatan guru.

Profil dconf menggunakan konfigurasi `user-db:user` dan `system-db:local`.

## 3. Konfigurasi Wallpaper
Wallpaper khusus EduTeacher OS ditempatkan pada direktori sistem `/usr/share/backgrounds/eduteacher/`.
Konfigurasi dconf digunakan untuk menentukan gambar wallpaper dan pengaturan tampilannya pada desktop Cinnamon.

## 4. Integrasi Asisten AI Guru
Layanan Gemini diintegrasikan melalui GNOME Web (`epiphany-browser`) dengan mode aplikasi mandiri (*chromeless*).
Peluncur dibuat melalui berkas `rpp-generator-ai.desktop` yang ditempatkan pada `/usr/share/applications/`. Peluncur tersebut mengarahkan pengguna langsung ke layanan Gemini untuk mendukung penyusunan RPP dan modul ajar.

## 5. Konfigurasi Plymouth
Tema Plymouth khusus EduTeacher OS ditempatkan pada direktori:
`/usr/share/plymouth/themes/eduteacher/`

Tema terdiri dari berkas konfigurasi `.plymouth`, skrip `.script`, dan aset gambar logo. Tema diaktifkan melalui pengaturan `update-alternatives`, kemudian initramfs diperbarui menggunakan `update-initramfs -u -k all`.

## 6. Konfigurasi Modul Grafis dan Initramfs
Beberapa modul grafis ditambahkan melalui berkas `/etc/initramfs-tools/modules`, yaitu:
- `vboxvideo`
- `drm_kms_helper`
- `fbcon`

Penambahan modul tersebut ditujukan untuk membantu menampilkan boot splash Plymouth pada lingkungan VirtualBox. Setelah konfigurasi dilakukan, initramfs diperbarui agar perubahan dapat diterapkan.

## 7. Konfigurasi Zona Waktu dan GRUB
Zona waktu sistem diarahkan ke `Asia/Jakarta` untuk menyesuaikan penggunaan Waktu Indonesia Barat (WIB).
Parameter `tz=Asia/Jakarta` ditambahkan pada konfigurasi boot di `boot/grub/grub.cfg` dan `boot/grub/loopback.cfg` untuk mendukung pengaturan zona waktu saat Live Boot.

## 8. Konfigurasi PolicyKit (Polkit)
Aturan PolicyKit ditambahkan melalui berkas `49-nopasswd-live.rules` pada direktori `/etc/polkit-1/rules.d/`.

Konfigurasi tersebut ditujukan untuk mengurangi kemunculan dialog permintaan autentikasi pada sesi Live EduTeacher OS. Aturan ini perlu ditinjau dari sisi keamanan sebelum sistem didistribusikan kepada pengguna.# Konfigurasi Sistem EduTeacher OS 26.04 LTS
