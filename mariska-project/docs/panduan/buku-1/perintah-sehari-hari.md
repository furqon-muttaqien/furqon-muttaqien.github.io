---
untuk: Pengelola server
---

# Perintah sehari-hari

## Menyalakan, mematikan, dan memeriksa

Semua perintah dijalankan dari folder pemasangan. Masuklah ke sana lebih dulu.

```sh
cd ~/mariska
```

<!-- lebar: 40 60 -->
| Perintah | Kegunaannya |
| --- | --- |
| `./mariska mulai` | Menyalakan situs |
| `./mariska berhenti` | Mematikan situs. Datanya tetap ada. |
| `./mariska status` | Melihat bagian mana yang sedang menyala |
| `./mariska catatan` | Melihat pesan terakhir jika ada masalah |
| `./mariska pengaturan-awal` | Menampilkan alamat Pengaturan Awal, selama belum diisi |
| `./mariska perbarui` | Memasang versi terbaru |
| `./mariska kembalikan` | Kembali ke versi sebelum pembaruan terakhir |
| `./mariska cadangan` | Melihat semua perintah cadangan |

!!! note "Catatan"

    Jika Mariska dipasang sebagai root, masuk dulu dengan sudo -iu mariska. Perintah ini menolak dijalankan sebagai root.

## Data contoh lewat perintah

Data contoh lebih mudah diatur di **Pengaturan Situs**, tab **Data Contoh**. Lewat perintah, jenisnya bisa dipilih.

```sh
./mariska contoh isi
./mariska contoh --karya isi
./mariska contoh hapus
```

Pilihannya --anggota, --karya, --kabar, --galeri, --proyek, dan --kerja-sama. Beberapa pilihan bisa ditulis sekaligus.

## Yang tidak boleh hilang

<!-- lebar: 34 66 -->
| Yang disimpan | Alasannya |
| --- | --- |
| Kata sandi cadangan | Tanpa kata sandi ini, cadangan tidak bisa dibuka di komputer lain oleh siapa pun |
| Berkas .env di folder mariska | Berisi kunci aplikasi dan kata sandi database. Jangan dikirim ke siapa pun. |
| Folder cadangan | Berisi semua data situs, dalam bentuk terenkripsi |

Kunci aplikasi (APP_KEY) ikut tersimpan di dalam cadangan. Jika kuncinya berubah, semua akun harus memasang ulang verifikasi dua langkah.
