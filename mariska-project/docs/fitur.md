---
title: Fitur
description: Katalog karya, profil anggota, kerja sama dan hibah, Rekap, Monev, mode Pusat Riset, dan API.
hide:
  - navigation
---

# Fitur Mariska

Mariska adalah CMS khusus riset. Berikut yang bisa dilakukan pengunjung, anggota, dan pengelola situs.

## Katalog Karya yang terisi dari DOI

- Publikasi, dataset, paten, hak cipta, dan prototipe dalam satu katalog.
- Tempel sampai 50 DOI sekaligus, atau unggah berkas BibTeX dari Scopus atau Google Scholar.
- Pengunjung menyaring menurut jenis, tahun, anggota, dan topik, lalu menyalin sitasi atau BibTeX.
- Prototipe berupa aplikasi web bisa dicoba langsung dari katalog.

![Lima cara menambah karya](gambar/situs/pusat-tambah.webp){ .layar loading="lazy" width="1500" height="938" }

## Profil anggota yang dihitung sendiri

- Jumlah publikasi, KI, proyek riset, dan daftar kolaborator dihitung dari karya dan proyek yang terbit.
- Klik satu kartu untuk membuka panel profil, tanpa meninggalkan daftarnya.
- Ketua dan Kepala Pusat Riset tampil paling depan, dan halaman Profil menyusun struktur organisasinya.
- Banyak profil bisa ditambahkan sekaligus dari Excel.

![Panel profil seorang anggota](gambar/situs/pusat-panel.webp){ .layar loading="lazy" width="1500" height="938" }

## Kerja sama, hibah, dan proyek yang saling terhubung

- Catat perjanjian, hibah riset, hibah kegiatan, SK, proyek riset, dan naskah yang sedang berjalan.
- Capaian luaran proyek dihitung dari karya yang terhubung ke proyek itu.
- Kerja sama tertutup (NDA) hanya menampilkan judul umum, dan nama mitranya bisa disembunyikan.
- Isian perjanjian dan SK bisa dibaca dari PDF dengan bantuan AI, jika Reader mengisi key layanannya.

![Daftar Kerja Sama dan Hibah di Ruang Kerja](gambar/situs/pusat-hibah.webp){ .layar loading="lazy" width="1500" height="938" }

## Rekap dan Monev yang siap diunduh

- Rekap menghitung karya, kerja sama, dan pendanaan per bulan atau per triwulan.
- Klik sebuah angka untuk melihat daftarnya.
- Monev mengumpulkan kegiatan, luaran, dan pendanaan satu anggota dalam satu tahun.
- Keduanya bisa diunduh sebagai Excel, dan Monev bisa dicetak dengan kop lembaga Anda.

![Monev satu anggota dalam satu tahun](gambar/situs/pusat-monev.webp){ .layar loading="lazy" width="1500" height="938" }

## Kabar yang fotonya langsung masuk Galeri

- Kegiatan, artikel, pengumuman, dan lowongan dalam dua bahasa.
- Foto dari Kegiatan dan Artikel otomatis menjadi album di Galeri.
- Album juga bisa dibuat sendiri, dan foto dapat diberi watermark logo Anda.
- Kabar pilihan tampil di carousel Beranda.

![Halaman Kabar di situs publik](gambar/situs/pusat-kabar.webp){ .layar loading="lazy" width="1500" height="938" }

## Tampilan yang mengikuti lembaga Anda

- Pilih satu dari enam huruf, warna footer, gaya judul Ringkas atau Tinggi, dan gaya kartu anggota Bulat atau Kotak.
- Setiap menu bisa memiliki warna, motif, atau fotonya sendiri. Motifnya bisa diam, bergerak di Beranda saja, atau di semua halaman.
- Halaman masuk bisa memakai foto latar dan tulisan sendiri. Nama tombol Ruang Kerja dan gambar watermark juga bisa diganti.
- Nyalakan hanya halaman yang diperlukan, termasuk halaman Bergabung untuk calon mahasiswa TA, magang, dan postdoctoral.
- Instansi di footer bisa berbeda dari instansi di Ruang Kerja.

![Halaman Katalog Karya dengan judul Tinggi dan warna sendiri](gambar/situs/kelompok-tampilan.webp){ .layar loading="lazy" width="1500" height="938" }

[Baca panduan Pengaturan Situs](panduan/buku-6/pengaturan-situs.md)

## Kelompok Riset atau Pusat Riset

Aplikasinya sama. Yang berbeda adalah susunan anggota dan siapa yang mengelolanya.

|  | Kelompok Riset | Pusat Riset |
| --- | --- | --- |
| Halaman Anggota | Satu daftar | Tab untuk setiap Kelompok Riset |
| Tutor mengelola | Isi semua anggota | Isi anggota Kelompok Risetnya sendiri |
| Reader mengelola | Seluruh situs | Seluruh situs |
| Rekap dan Monev | Pilih anggota | Pilih Kelompok Riset, lalu anggota |
| Pimpinan | Ketua dan sekretaris | Kepala Pusat Riset, serta ketua dan sekretaris setiap kelompok |

## Empat level akses

| Level | Yang bisa dilakukan |
| --- | --- |
| Fellow | Menambah isi dan mengelola miliknya sendiri. Periset juga mengelola profil orang yang ia bimbing. |
| Tutor | Mengelola isi semua anggota, Master Data, dan akun Fellow. Di mode Pusat Riset, hanya Kelompok Risetnya sendiri. |
| Reader | Seperti Tutor untuk seluruh situs, ditambah semua akun, Pimpinan, Jabatan, Kategori Luaran, Kelompok Riset, Pengaturan Situs, Server Lain, dan Catatan Aktivitas. |
| Dean | Melihat Dasbor dan Rekap seluruh situs. Dean tidak mengubah isi situs. |

Tutor dan Reader bisa memilih **Lihat sebagai Fellow** untuk sementara, lalu kembali ke levelnya kapan saja.

## API yang hanya bisa membaca

Situs fakultas atau sistem lain bisa mengambil daftar publikasi langsung dari Mariska. API mati sejak awal, dan Reader memilih data yang dibuka untuk setiap key.

```
curl -H "Authorization: Bearer KEY" "https://riset.example.org/api/v1/karya?halaman=1"
```

| Kelompok | Datanya | Syarat key |
| --- | --- | --- |
| Publik | Anggota, karya, proyek riset, kerja sama, dan Kabar yang sudah tampil di situs | Tanpa syarat tambahan |
| Internal | Draf karya, proyek, kerja sama, dan Kabar, serta Naskah berjalan, Nilai dana, dan Monev | Alamat IP dan masa berlaku paling lama satu tahun |
| Sensitif | Nomor HP anggota, SK pendanaan dan berkasnya, serta data tertutup yang disamarkan | Seperti Internal, ditambah alasan |

[Baca panduan API](panduan/buku-6/api-untuk-sistem-lain.md)

## Pengaman yang sudah menyala sejak awal

- **Verifikasi dua langkah** wajib untuk semua akun di Ruang Kerja.
- **Cadangan setiap malam** terenkripsi, diuji setelah dibuat, dan disimpan 14 hari.
- **Catatan Aktivitas** mencatat perubahan penting beserta pelakunya, dan catatannya tidak bisa diubah.
- **Data di server Anda.** Isi situs tidak dikirim ke pengembang. API dan pembacaan berkas dengan AI mati sampai Reader menyalakannya.
