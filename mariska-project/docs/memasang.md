---
title: Memasang
description: Kebutuhan server, unduhan mariska.sh, dan langkah memasang di laptop atau server.
hide:
  - navigation
---

# Cara memasang Mariska

Satu berkas untuk laptop maupun server. Berkas yang sama juga dipakai jika pemasangannya terputus dan perlu diulang.

[Unduh mariska.sh](mariska.sh){ .md-button .md-button--primary download="mariska.sh" }

## Yang diperlukan

| Kebutuhan | Keterangan |
| --- | --- |
| Sistem operasi | Ubuntu atau Debian 64-bit. Di Windows, pakai Ubuntu di WSL2. |
| Prosesor | Intel atau AMD 64-bit. Prosesor ARM belum didukung. |
| Ruang kosong | Minimal 5 GB, ditambah ruang untuk foto, PDF, dan cadangan |
| Internet | Diperlukan saat memasang dan memperbarui |
| Docker | Jika belum ada, dipasang oleh skripnya setelah Anda setuju |
| Berkas pemasang | Satu berkas, yaitu mariska.sh |

## Di laptop, untuk mencoba

1. Di Windows, buka **PowerShell** dengan Run as administrator, lalu pasang Ubuntu. Lewati langkah ini jika Ubuntu sudah ada.

    ```
    wsl --install
    ```

2. Di Ubuntu, unduh dan jalankan pemasangnya.

    ```
    cd ~
    curl -fsSLO https://furqon-muttaqien.github.io/mariska-project/mariska.sh
    bash mariska.sh
    ```

3. Saat ditanya Alamat, tekan Enter. Situsnya terbuka di `http://localhost:8080` dan hanya bisa dilihat dari laptop itu.

[Langkah lengkap di laptop](panduan/buku-1/memasang-di-laptop.md)

## Di server, untuk semua orang

1. Siapkan nama domain yang sudah menunjuk ke server, lalu masuk ke server dari laptop.

    ```
    ssh AKUN@ALAMAT
    ```

2. Di server, unduh dan jalankan pemasangnya.

    ```
    cd ~
    curl -fsSLO https://furqon-muttaqien.github.io/mariska-project/mariska.sh
    bash mariska.sh
    ```

3. Saat ditanya Alamat, isi nama domainnya. Jika port 80 atau 443 sudah dipakai web server lain, contoh pengaturannya ditampilkan di akhir.

[Langkah lengkap di server](panduan/buku-1/memasang-di-server.md)

## Lanjutkan di browser

Setelah selesai, terminal menampilkan alamat Pengaturan Awal. Di sana Anda memilih jenis situs, mengisi nama, logo, dan warna, lalu membuat akun pertama.

Nyalakan **Isi dengan data contoh** untuk melihat semua bagian situs dengan isi rekaan. Data contoh bisa dihapus sekaligus nanti.

[Panduan Pengaturan Awal](panduan/buku-1/pengaturan-awal-di-browser.md)

!!! warning "Yang belum diuji pengembang"
    HTTPS otomatis belum dicoba dengan sertifikat asli di server publik. Salinan cadangan ke server kedua belum dicoba di dua server sungguhan. Setelah memasangnya, periksa hasilnya dengan langkah di Buku 1.
