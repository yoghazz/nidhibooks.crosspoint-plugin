NidhiBooks untuk CrossPoint
===========================

Telusuri Rak Buku NidhiBooks langsung dari e-reader: pilih buku, unduh ke
kartu SD, lalu baca offline. Mendukung pencarian judul/penulis dan daftar
"Sedang Dibaca" / "Selesai". Buku hasil pembelian Alih Kepemilikan (koin)
otomatis tampil di daftar ini.

Instalasi
---------

Lewat Plugin Hub (otomatis):

1. Buka Home -> Plugins -> Plugin Hub.
2. Cari "NidhiBooks", lalu pilih Install.

Manual (sideload):

1. Salin folder ini menjadi /plugins/nidhibooks/ di kartu SD
   (atau /.crosspoint/plugins/nidhibooks/).
2. Aktifkan Settings -> Connectivity -> Plugins.
3. Buka Home -> Plugins -> NidhiBooks.

Pemakaian
---------

1. Pertama kali, layar menampilkan kode6 digit (contoh123-456) beserta QR.
2. Pindai QR dengan ponsel (atau buka tautannya) - situs NidhiBooks terbuka
   dan modal "Tautkan Perangkat" muncul otomatis dengan kode sudah terisi.
   Login ke NidhiBooks bila diminta, lalu tekan "Tautkan Perangkat Sekarang".
3. Katalog Rak Buku terbuka: pilih "Semua Buku", "Sedang Dibaca", atau
   "Selesai". Gunakan ikon pencarian untuk mencari judul atau penulis.
4. Tekan sebuah buku untuk mengunduh. File tersimpan di /NidhiBooks/ pada
   kartu SD dan muncul di Library (pilih Refresh Library bila perlu).

Keluar / hapus sesi
-------------------

Hapus file token.json di dalam folder plugin ini (via File Transfer atau
kartu SD di komputer), lalu buka plugin lagi untuk login baru.

Catatan
-------

- Kode persetujuan berlaku 10 menit dan hanya bisa dipakai sekali.
- Sesi tersimpan sebagai token.json di folder plugin - jangan bagikan
  folder plugin ini ke orang lain.
- Koneksi internet diperlukan saat unduh dan saat sinkron progres.
