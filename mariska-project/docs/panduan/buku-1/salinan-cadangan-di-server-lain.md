---
untuk: Pengelola server
---

# Salinan cadangan di server lain

## Cara kerjanya

Server Linux kedua menarik cadangan dari server situs setiap 3 jam. Server kedua yang menghubungi, jadi server situs tidak bisa menghapus salinannya.

- Server kedua hanya memerlukan ssh dan cron, tanpa Docker.
- Kunci yang dipasang hanya bisa membaca cadangan, tidak bisa menjalankan perintah lain.
- Yang disimpan adalah semua cadangan 30 hari, ditambah satu per bulan selama 12 bulan.

!!! note "Catatan"

    Fitur ini belum diuji pengembang di dua server sungguhan. Setelah memasangnya, pastikan salinannya benar-benar ada dengan perintah status dan periksa.

## Menyiapkan server kedua

**Di server situs**, pastikan sudah ada cadangan.

```sh
cd ~/mariska
./mariska cadangan buat
```

**Di server kedua**, ganti AKUN dan ALAMAT dengan milik server situs.

```sh
mkdir -p ~/cadangan-mariska
cd ~/cadangan-mariska
scp AKUN@ALAMAT:mariska/docker/cadangan/tarik-cadangan.sh .
chmod +x tarik-cadangan.sh
./tarik-cadangan.sh siapkan AKUN@ALAMAT
```

Perintah terakhir membuat kunci SSH, memasang jadwalnya, dan menarik cadangan pertama.

!!! note "Catatan"

    Jika port SSH-nya bukan 22, tulis scp -P PORT, lalu siapkan AKUN@ALAMAT PORT. Jika Mariska dipasang sebagai root, foldernya /home/mariska/mariska, dan tulis: siapkan root@ALAMAT 22 /home/mariska/mariska

## Memeriksa salinannya

**Di server kedua:**

```sh
cd ~/cadangan-mariska
./tarik-cadangan.sh status
./tarik-cadangan.sh periksa
```

- **status** menampilkan cadangan terbaru, sisa ruang, dan jadwalnya.
- **periksa** memastikan berkas di sana tidak berubah.

!!! note "Catatan"

    Kata sandi pembukanya tidak ikut tersalin. Simpan di tempat ketiga, bukan di salah satu server.
