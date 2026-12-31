---
untuk: Reader
---

# API untuk sistem lain

## Kegunaan dan pengamannya

API membuat sistem lain bisa membaca data situs ini, misalnya situs fakultas yang menampilkan daftar publikasi. API mati sejak awal, hanya bisa membaca, dan tidak pernah menerima data.

<!-- lebar: 16 48 36 -->
| Kelompok | Datanya | Syarat key |
| --- | --- | --- |
| Publik | Anggota, karya, proyek riset, kerja sama, dan Kabar yang sudah tampil di situs | Tanpa syarat tambahan |
| Internal | Draf karya, proyek, kerja sama, dan Kabar, serta Naskah berjalan, Nilai dana, dan Monev | Alamat IP dan masa berlaku paling lama satu tahun |
| Sensitif | Nomor HP anggota, SK pendanaan dan berkasnya, serta data tertutup yang disamarkan | Seperti Internal, ditambah alasan |

!!! note "Catatan"

    Data tertutup selalu dikirim dengan judul umum dan tulisan "Mitra dirahasiakan". Judul dan mitra aslinya tidak pernah dikirim.

## Menyalakan API

1. Buka **Pengaturan Situs**, tab **Kunci dan Layanan**, lalu klik **Kelola key API**.
2. Klik **Nyalakan API**, lalu **Nyalakan**.

Belum ada data yang terbuka sampai Anda membuat key. **Matikan API** menghentikan semua key sekaligus, misalnya saat ada masalah.

![Gambar layar](../../gambar/5-api-nyala.webp){ width="488" }
*Konfirmasi sebelum API menyala.*

## Membuat key

Buat satu key untuk setiap sistem, supaya satu key bisa dicabut tanpa mengganggu yang lain.

1. Klik **Buat key**.
2. Isi **Sistem yang memakainya**, misalnya Situs Fakultas.
3. Centang hanya data yang diperlukan sistem itu.

    ![Gambar layar](../../gambar/5-api-buat.webp){ width="601" }
    *Bagian atas form Buat key, dengan data yang dicentang.*

4. Isi **Alamat IP sistemnya** dan **Berlaku sampai**. Keduanya wajib untuk data internal dan sensitif, dan boleh kosong untuk data publik.
5. Baca peringatannya. Data yang sudah terkirim berada di luar kendali situs ini.
6. Isi **Kata sandi Anda** dan **Kode verifikasi**, lalu klik **Buat key**.

    ![Gambar layar](../../gambar/5-api-terbatas.webp){ width="684" }
    *Isian yang wajib untuk data internal dan sensitif.*

7. Salin key-nya, lalu kirim lewat jalur yang aman kepada pengelola sistem itu.
8. Klik **Sudah saya salin**.

!!! note "Catatan"

    Key tidak bisa ditampilkan lagi. Jika terlewat, cabut key itu dan buat yang baru.

![Gambar layar](../../gambar/5-api-key.webp){ width="712" }
*Key hanya ditampilkan sekali. Di gambar ini sebagian hurufnya disamarkan.*

## Memantau dan mencabut key

- **Ubah atau perpanjang** mengganti data yang dibuka, alamat IP, atau masa berlakunya. Perlu kata sandi dan kode verifikasi.
- **Lihat pemakaian** menampilkan seratus catatan terakhir. Catatannya disimpan satu tahun.
- **Cabut** langsung menghentikan key itu, tanpa kata sandi.

![Gambar layar](../../gambar/5-api.webp){ width="760" }
*Daftar key dan menu Kelola.*

- Key yang baru dibuat atau segera berakhir muncul di **Perlu ditindaklanjuti** di Dasbor Reader.

!!! note "Catatan"

    Setelah data dipulihkan dari cadangan, periksa daftar ini. Key yang dicabut setelah cadangan itu dibuat menjadi berlaku lagi.

![Gambar layar](../../gambar/5-api-pemakaian.webp){ width="760" }
*Pemakaian satu key.*

## Petunjuk untuk pengelola sistem lain

Berikan halaman ini kepada orang yang akan memakai key-nya. Ganti riset.example.org dengan alamat situs Anda, dan KEY dengan key-nya.

```sh
curl -H "Authorization: Bearer KEY" https://riset.example.org/api/v1
curl -H "Authorization: Bearer KEY" "https://riset.example.org/api/v1/karya?halaman=2"
```

Perintah pertama menampilkan data yang boleh dibaca key itu. Jawabannya JSON berisi halaman, per_halaman, jumlah, dan data.

<!-- lebar: 18 82 -->
| Kelompok | Nama data di alamatnya |
| --- | --- |
| Publik | anggota, karya, proyek, kerja-sama, kabar |
| Internal | karya-draf, proyek-draf, kerja-sama-draf, kabar-draf, naskah, dana, monev (dengan ?tahun=2026) |
| Sensitif | nomor-hp, sk, tertutup |

- Setiap key boleh meminta 60 kali per menit dari setiap alamat.
- Satu halaman berisi paling banyak 100 data, dan 20 untuk Monev.

!!! note "Catatan"

    Simpan key di server, jangan di kode halaman web, karena pengunjung bisa membacanya.
