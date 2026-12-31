---
untuk: Pengelola server
---

# Memasang di laptop

## Laptop Windows: menyiapkan Ubuntu

**Di PowerShell**, yang dibuka dengan Run as administrator:

1. Pasang Ubuntu di WSL2.

    ```sh
    wsl --install
    ```

2. Mulai ulang laptopnya jika diminta.

**Di Ubuntu**, yang dibuka dari menu Start:

1. Buat nama pengguna dan kata sandi saat diminta. Kata sandi tidak terlihat saat diketik.
2. Pastikan Anda berada di folder rumah.

    ```sh
    cd ~
    ```

!!! note "Catatan"

    Kerjakan semua langkah berikutnya di jendela Ubuntu. Jangan memasang di folder /mnt/c, karena folder itu milik Windows dan ditolak oleh Mariska.

## Mengunduh dan menjalankan pemasang

**Di Ubuntu:**

1. Unduh pemasangnya.

    ```sh
    curl -fsSLO https://furqon-muttaqien.github.io/mariska-project/mariska.sh
    ```

2. Jalankan.

    ```sh
    bash mariska.sh
    ```

3. Ketik kata sandi Ubuntu Anda jika diminta.
4. Jika Docker belum ada, tekan Enter untuk menyetujui pemasangannya.
5. Saat ditanya **Alamat**, tekan Enter tanpa mengisi apa pun. Situs dipasang hanya untuk laptop ini.
6. Tunggu beberapa menit sampai muncul tulisan **Tinggal satu langkah**.
7. Salin alamat yang ditampilkan, lalu buka di browser. Lanjutkan ke bab Pengaturan Awal.

!!! note "Catatan"

    Pemasangnya aman dijalankan ulang. Jika unduhannya terputus, ulangi perintah nomor 2.

## Membuka situs di hari berikutnya

1. Buka Ubuntu dari menu Start.
2. Buka http://localhost:8080 di browser. Jika port itu sudah terpakai saat memasang, Mariska memakai port berikutnya.
3. Jika situsnya belum terbuka, nyalakan dari Ubuntu.

    ```sh
    cd ~/mariska
    ./mariska mulai
    ```

Alamatnya ditampilkan di akhir perintah itu.

!!! note "Catatan"

    Situs di laptop hanya bisa dibuka dari laptop itu sendiri.
