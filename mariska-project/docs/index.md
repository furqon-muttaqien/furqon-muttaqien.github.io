---
# Teks beranda. Ubah tulisan di sebelah kanan tanda titik dua, lalu simpan. Susunan dan desainnya ada di overrides/beranda.html.
template: beranda.html
title: CMS untuk Kelompok dan Pusat Riset
hide:
  - navigation
  - toc
  - path

kepala:
  judul: Mariska
  kalimat: Manajemen Riset dan Karya
  penjelasan: CMS (sistem pengelola konten) untuk laboratorium, kelompok keahlian, kelompok riset, dan pusat riset. Situs dan monitoring riset dalam satu aplikasi. Karya, kerja sama, dan hibah cukup dicatat sekali, lalu tampil di situs dan terhitung di laporan.
  catatan: Tanpa biaya untuk lembaga riset, pendidikan, pemerintah, dan nirlaba.

layar:
  judul: Satu bagian untuk pengunjung, satu untuk anggota
  publik: Situs publik
  publik_isi: Profil, Katalog Karya, Anggota, Riset & Mitra, Kabar, dan Galeri, dalam bahasa Indonesia dan Inggris.
  kerja: Ruang Kerja
  kerja_isi: Tempat anggota mengisi situs. Nilai dana, SK, dan naskah yang belum terbit tidak pernah tampil di situs publik.

keunggulan:
  judul: Dicatat sekali, dipakai di mana-mana
  kartu:
    - ikon: lucide/book-open-check
      judul: Karya terisi dari DOI
      isi: Tempel sampai 50 DOI sekaligus. Judul, penulis, dan jurnalnya terisi sendiri. BibTeX, Dataverse, dan sertifikat KI juga bisa.
    - ikon: lucide/chart-column
      judul: Laporan siap diunduh
      isi: Rekap dan Monev dihitung dari data yang sudah ada, lalu diunduh sebagai Excel atau dicetak dengan kop lembaga Anda.
    - ikon: lucide/users
      judul: Profil yang selalu terbaru
      isi: Jumlah karya dan daftar kolaborator setiap anggota dihitung dari karya dan proyek yang terbit.
    - ikon: lucide/handshake
      judul: Kerja sama dan hibah
      isi: Perjanjian, SK, proyek, dan target luaran saling terhubung. Yang tertutup hanya menampilkan judul umum.
    - ikon: lucide/shield-check
      judul: Aman sejak awal
      isi: Verifikasi dua langkah wajib untuk semua akun, cadangan terenkripsi setiap malam, dan perubahan penting tercatat.
    - ikon: lucide/plug
      judul: Terhubung ke sistem lain
      isi: API yang hanya bisa membaca, dengan pilihan data untuk setiap key. Mati sampai Anda menyalakannya.

mode:
  judul: Untuk satu kelompok, atau satu pusat riset
  penjelasan: Pilih jenisnya saat pertama kali membuka situs. Jenisnya bisa diganti nanti tanpa menghapus data.
  kelompok: Kelompok Riset
  kelompok_isi: Satu daftar anggota dengan ketua dan sekretaris. Tutor membantu mengelola isi semua anggota.
  pusat: Pusat Riset
  pusat_isi: Beberapa Kelompok Riset dalam satu situs, dengan struktur organisasi serta Rekap dan Monev per kelompok.

pasang:
  judul: Tiga langkah memasang
  langkah:
    - judul: Unduh pemasangnya
      isi: Di Ubuntu atau Debian. Di Windows, pakai Ubuntu lewat WSL2.
      perintah: curl -fsSLO https://furqon-muttaqien.github.io/mariska-project/mariska.sh
    - judul: Jalankan
      isi: Database dan aplikasinya disiapkan sendiri. Tunggu beberapa menit.
      perintah: bash mariska.sh
    - judul: Isi di browser
      isi: Buka alamat yang ditampilkan, lalu isi nama, logo, warna, dan akun pertama. Data contoh bisa langsung dinyalakan.

# Untuk menambah situs, salin tiga baris mulai dari tanda "-" (nama, alamat, isi), lalu tempel di bawahnya dengan spasi yang sama.
pengguna:
  judul: Digunakan oleh
  penjelasan: Situs yang sudah berjalan memakai Mariska.
  situs:
    - nama: ACMath
      alamat: https://acmath.brin.go.id
      isi: Kelompok Riset Matematika Komputasi dan Terapan (ACM), Pusat Riset Komputasi, BRIN.

undang:
  judul: Ingin mengenal Mariska lebih dekat?
  isi: Saya bersedia diundang untuk sosialisasi, demo, atau workshop penggunaan Mariska di lembaga Anda, secara daring maupun luring.
  tombol: Undang untuk workshop

penutup:
  judul: Siap dicoba
  isi: Enam buku panduan tersedia di browser, Word, dan PowerPoint, dari pemasangan sampai administrasi situs.
  kontak: fh.muttaqien@gmail.com
---
