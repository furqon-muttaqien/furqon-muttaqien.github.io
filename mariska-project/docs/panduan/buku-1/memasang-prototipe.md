---
untuk: Pengelola server
---

# Memasang prototipe

## Memasang dan memperbarui aplikasi

Prototipe adalah aplikasi yang bisa dicoba pengunjung dari Katalog Karya. Aplikasinya dipasang di sini, lalu ditambahkan ke katalog lewat Ruang Kerja seperti di [Buku 4](../buku-4/index.md).

1. Taruh kode aplikasinya di folder rumah, misalnya ~/peta-banjir.
2. Periksa kodenya, karena Dockerfile di dalamnya dijalankan saat penyusunan.
3. Pasang. Nama foldernya menjadi nama aplikasi.

    ```sh
    cd ~/mariska
    ./mariska prototipe pasang ~/peta-banjir
    ```

<!-- lebar: 50 50 -->
| Perintah | Kegunaannya |
| --- | --- |
| `./mariska prototipe perbarui peta-banjir` | Setelah kode di folder itu berubah |
| `./mariska prototipe daftar` | Melihat semua aplikasi |
| `./mariska prototipe catatan peta-banjir` | Melihat pesan jika bermasalah |
| `./mariska prototipe cabut peta-banjir` | Menghapus aplikasi dari server |

## Syarat aplikasinya

- Ada Dockerfile dengan satu baris EXPOSE, dan aplikasinya menerima sambungan dari 0.0.0.0.
- Streamlit tidak perlu diatur lagi. Aplikasi yang hanya bisa berjalan di alamat utama, misalnya Shiny, memerlukan baris LABEL mariska.alamat=potong di Dockerfile.
- Data dan pustakanya sudah ada di dalam aplikasi, karena tidak ada internet saat berjalan.
- Hanya folder /tmp yang bisa ditulisi, dan isinya hilang saat aplikasi dimulai ulang.
- Batas bawaannya memori 1 GB dan 1 inti CPU. Keduanya bisa diganti saat memasang.

    ```sh
    ./mariska prototipe pasang ~/peta-banjir --memori 2g --cpu 2
    ```
