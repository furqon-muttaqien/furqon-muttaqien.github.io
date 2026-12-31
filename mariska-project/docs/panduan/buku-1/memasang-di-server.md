---
untuk: Pengelola server
---

# Memasang di server

## Mengunduh dan menjalankan pemasang

**Di laptop**, buka PowerShell atau terminal, lalu masuk ke server. Ganti AKUN dan ALAMAT.

```sh
ssh AKUN@ALAMAT
```

**Di server:**

1. Unduh pemasangnya.

    ```sh
    curl -fsSLO https://furqon-muttaqien.github.io/mariska-project/mariska.sh
    ```

2. Jalankan.

    ```sh
    bash mariska.sh
    ```

3. Setujui pemasangan Docker jika ditanya.
4. Isi **Alamat** dengan nama domain Anda, misalnya riset.example.org.
5. Tunggu sampai muncul tulisan **Tinggal satu langkah**, lalu buka alamatnya di browser.

!!! note "Catatan"

    Jika dijalankan sebagai root, pemasangnya membuat pengguna bernama mariska dan memasang di rumah pengguna itu. Sebelum menjalankan perintah lain, masuk dulu dengan: sudo -iu mariska

## HTTPS otomatis

Jika port 80 dan 443 masih kosong, Mariska membuat dan memperpanjang sertifikat HTTPS sendiri dari Let's Encrypt. Tidak ada yang perlu diatur, selama:

- DNS alamatnya sudah menunjuk ke server ini,
- port 80 dan 443 terbuka dari internet, termasuk di pengaturan firewall penyedia servernya.

Setelah selesai, buka alamat situs dengan https:// dan pastikan browser tidak menampilkan peringatan.

!!! note "Catatan"

    Bagian ini belum diuji pengembang dengan sertifikat asli di server publik. Jika gagal, periksa kedua syarat di atas, lihat pesannya dengan ./mariska catatan, lalu ulangi dengan ./mariska mulai.

## Di belakang web server yang sudah ada

Jika port 80 atau 443 sudah dipakai, Mariska berjalan di belakang web server itu, dan contoh pengaturannya ditampilkan di akhir pemasangan. Contoh untuk Nginx, di dalam server yang memegang sertifikat HTTPS:

```nginx
client_max_body_size 60m;
location / {
    proxy_pass http://127.0.0.1:8080;
    proxy_read_timeout 180s;
    proxy_http_version 1.1;
    proxy_set_header Upgrade $http_upgrade;
    proxy_set_header Connection $http_connection;
    proxy_set_header Host $host;
    proxy_set_header X-Real-IP $remote_addr;
    proxy_set_header X-Forwarded-For $remote_addr;
    proxy_set_header X-Forwarded-Proto $scheme;
}
```

1. Salin bagian itu, lalu sesuaikan nomor port-nya dengan yang ditampilkan pemasang.
2. Periksa pengaturannya, lalu muat ulang Nginx.

    ```sh
    sudo nginx -t && sudo systemctl reload nginx
    ```

!!! note "Catatan"

    X-Real-IP wajib berisi alamat asli pengunjung. Tanpa itu, semua pengunjung dianggap satu alamat, sehingga batas percobaan masuk berlaku untuk semua orang bersama-sama dan batas alamat IP key API tidak bekerja.

## Server yang internetnya dibatasi

Server yang tidak boleh mengunduh dari internet tetap bisa memakai Mariska. Aplikasinya dikirim sebagai satu berkas, mariska-paket.tar, yang disusun pengembang dari kode sumbernya. Mintalah lewat kontak di situs Mariska.

Docker, rsync, dan tar harus sudah terpasang di server itu.

**Di server**, untuk pemasangan pertama:

```sh
tar -xf ~/mariska-paket.tar -C ~ && cd ~/mariska
./mariska siapkan https://riset.example.org
./mariska pasang
```

**Di server**, setiap ada paket baru:

```sh
cd ~/mariska
./mariska perbarui ~/mariska-paket.tar
```
