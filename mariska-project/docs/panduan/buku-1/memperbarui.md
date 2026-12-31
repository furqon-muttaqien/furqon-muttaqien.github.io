---
untuk: Pengelola server
---

# Memperbarui

## Memasang versi terbaru

**Di Ubuntu atau di server:**

```sh
cd ~/mariska
./mariska perbarui
```

Perintah itu berturut-turut:

1. mengunduh versi baru, dan berhenti jika versi Anda sudah yang terbaru,
2. menyimpan versi yang sekarang di ~/mariska-sebelumnya,
3. menutup situs dan mencadangkan data,
4. memasang versi baru, lalu membuka situs lagi.

!!! note "Catatan"

    Pilih waktu yang sepi. Selama pembaruan, pengunjung melihat keterangan bahwa situs sedang ditutup sementara.

## Jika pembaruan gagal

Situs tetap tertutup sampai pembaruannya selesai atau dibatalkan. Baca pesan kesalahannya lebih dulu, lalu pilih salah satu.

- Setelah sebabnya diperbaiki, lanjutkan pemasangannya.

    ```sh
    ./mariska pasang
    ```

- Atau kembali ke versi sebelumnya, lalu ketik YA saat diminta.

    ```sh
    ./mariska kembalikan
    ```

!!! note "Catatan"

    Data tetap ada setelah kembali, tetapi isian yang hanya dikenal versi baru ikut hilang. Yang tersimpan hanya satu versi sebelumnya.
