# Situs Mariska

Sumber situs dan panduan **Mariska: Manajemen Riset dan Karya**, https://furqon-muttaqien.github.io/mariska-project/

## Mengubah tulisan

1. Buka halamannya di situs, lalu klik ikon pensil di kanan judul. GitHub membuka teksnya.
2. Ubah tulisannya, lalu klik **Commit changes**.
3. Tunggu beberapa menit. Situsnya diperbarui sendiri. Kemajuannya terlihat di tab **Actions**.

Beranda tidak punya ikon pensil. Teksnya ada di [`mariska-project/docs/index.md`](mariska-project/docs/index.md). Ubah tulisan di sebelah kanan tanda titik dua dan jangan ubah spasi di depannya. Jika tulisannya mengandung titik dua, apit dengan tanda kutip.

Jika ada kesalahan penulisan yang membuat situs gagal dibuat, Actions menampilkan tanda merah dan situs yang lama tetap tampil.

## Letak berkas

| Berkas | Isi |
| --- | --- |
| `mariska-project/docs/` | Semua halaman (Markdown), gambar, pemasang, dan unduhan |
| `mariska-project/docs/panduan/` | Enam buku panduan, satu berkas per bab |
| `mariska-project/zensical.toml` | Nama situs, menu, dan urutan bab |
| `mariska-project/overrides/` | Susunan beranda |
| `mariska-project/docs/gaya/`, `docs/skrip/` | Warna, tata letak, dan animasi |
| `mariska-project/requirements.txt` | Versi Zensical yang dikunci |

Bab baru harus ditambahkan juga ke menu di `zensical.toml`.

## Word dan PowerPoint

Halaman panduan di sini adalah sumbernya. Buku Word dan PowerPoint di `docs/unduh/` dibuat dari halaman ini, tidak pernah sebaliknya, sehingga suntingan di sini tidak tertimpa. Buku tidak ikut berubah sendiri. Buat ulang setiap kali akan menerbitkan edisi baru.

Repositori ini publik. Jangan menaruh kata sandi, data asli, atau kode aplikasi di sini.
