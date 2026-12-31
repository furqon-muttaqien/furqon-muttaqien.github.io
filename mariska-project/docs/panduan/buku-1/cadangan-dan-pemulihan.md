---
untuk: Pengelola server
---

# Cadangan dan pemulihan

## Cadangan otomatis setiap malam

Mariska mencadangkan data setiap pukul 02.00 WIB, selama server menyala. Malam yang terlewat karena komputer mati disusulkan saat menyala lagi.

- Satu berkas berisi database, semua unggahan, dan kunci aplikasi.
- Berkasnya terenkripsi dan langsung diuji setelah dibuat.
- Cadangan yang lebih lama dari 14 hari dihapus setelah yang baru berhasil.
- Jika cadangannya gagal atau berhenti lebih dari 26 jam, Reader melihat peringatan di Dasbor.

<!-- lebar: 36 64 -->
| Yang tidak ikut dicadangkan | Cara mengamankannya |
| --- | --- |
| Pengaturan lain di berkas .env | Dibuat ulang saat memasang di tempat baru |
| Kode aplikasi prototipe | Disimpan oleh pembuatnya |

## Menyimpan kata sandi cadangan

Kerjakan sekali, segera setelah memasang.

```sh
cd ~/mariska
./mariska cadangan sandi
```

Simpan kata sandi yang tampil di pengelola kata sandi, atau tulis di kertas dan simpan di lemari terkunci.

!!! note "Catatan"

    Jangan menyimpannya hanya di server yang sama. Jika server itu rusak, cadangan yang sudah Anda salin tidak bisa dibuka.

## Membuat, memeriksa, dan menyalin cadangan

<!-- lebar: 46 54 -->
| Perintah | Kegunaannya |
| --- | --- |
| `./mariska cadangan buat` | Membuat cadangan sekarang juga |
| `./mariska cadangan daftar` | Melihat semua cadangan |
| `./mariska cadangan periksa` | Memastikan cadangan terbaru utuh dan bisa dibuka |
| `./mariska cadangan salin` | Menyalin yang terbaru ke folder Documents\Cadangan Mariska di Windows |
| `./mariska cadangan salin FOLDER` | Menyalin yang terbaru ke folder lain, misalnya cakram luar |
| `./mariska cadangan bersihkan` | Menghapus semua cadangan kecuali yang terbaru |

!!! note "Catatan"

    Cadangan di server yang sama tidak menolong jika servernya rusak. Salin secara berkala ke tempat lain, atau siapkan server kedua seperti di bab berikutnya.

## Memulihkan data

Pemulihan mengganti seluruh data situs, bukan sebagian. Untuk satu isi yang terhapus, pakai Keranjang Sampah di Ruang Kerja.

```sh
cd ~/mariska
./mariska cadangan pulihkan
```

1. Ketik nomor cadangan dari daftar yang tampil, lalu ketik **pulihkan** untuk melanjutkan.
2. Tunggu sampai muncul tulisan **Data sudah dipulihkan**.
3. Masuk lagi. Kata sandi dan verifikasi dua langkah kembali seperti saat cadangan itu dibuat.
4. Periksa daftar key API. Key yang dicabut setelah cadangan itu dibuat menjadi berlaku lagi.

!!! note "Catatan"

    Keadaan sebelum pemulihan disimpan sebagai cadangan pengaman. Jika ada langkah yang gagal, keadaan semula dikembalikan.

## Memindahkan situs ke komputer lain

Cara ini juga dipakai untuk memindahkan isi dari laptop ke server.

**Di komputer lama:**

```sh
cd ~/mariska
./mariska cadangan buat
./mariska cadangan sandi
scp cadangan/NAMA-BERKAS AKUN@ALAMAT:
```

**Di komputer baru:**

1. Pasang Mariska seperti biasa, dengan versi yang sama atau lebih baru.
2. Pulihkan dari berkas tadi, lalu ketik kata sandi cadangan dari komputer lama saat diminta.

    ```sh
    cd ~/mariska
    ./mariska cadangan pulihkan ~/NAMA-BERKAS
    ```

!!! note "Catatan"

    NAMA-BERKAS ditampilkan setelah cadangan dibuat, dan berakhiran .tar.gz.gpg. Jangan mengganti namanya. Pasang lagi prototipenya setelah itu.
