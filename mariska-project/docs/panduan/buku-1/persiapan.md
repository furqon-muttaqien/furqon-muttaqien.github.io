---
untuk: Pengelola server
---

# Persiapan

## Yang diperlukan

<!-- lebar: 30 70 -->
| Kebutuhan | Keterangan |
| --- | --- |
| Sistem operasi | Ubuntu atau Debian 64-bit. Di Windows, pakai Ubuntu di WSL2. |
| Prosesor | Intel atau AMD 64-bit. Prosesor ARM belum didukung. |
| Ruang kosong | Minimal 5 GB, ditambah ruang untuk foto, PDF, dan cadangan |
| Internet | Diperlukan saat memasang dan memperbarui |
| Docker | Jika belum ada, dipasang oleh skripnya setelah Anda setuju |
| Berkas pemasang | Satu berkas, yaitu mariska.sh |

Unduh pemasangnya dari https://furqon-muttaqien.github.io/mariska-project/.

!!! note "Catatan"

    Nama, logo, warna, dan akun pertama tidak diisi saat memasang. Semuanya diisi di browser setelah pemasangan selesai.

## Memilih tempat memasang

<!-- lebar: 28 36 36 -->
|  | Laptop | Server |
| --- | --- | --- |
| Cocok untuk | Mencoba dan menyiapkan isi | Situs yang dibuka semua orang |
| Alamat | http://localhost:8080 | Nama domain dengan HTTPS |
| Bisa dibuka orang lain | Tidak | Ya |
| Domain dan DNS | Tidak perlu | Perlu |

Anda bisa mulai di laptop, lalu memindahkan isinya ke server lewat cadangan. Langkahnya ada di bab Cadangan dan pemulihan.

## Menyiapkan domain untuk server

Bagian ini hanya untuk pemasangan di server.

1. Pilih alamatnya, misalnya riset.example.org.
2. Minta pengelola domain membuat catatan DNS jenis A yang menunjuk ke alamat IP server Anda.
3. Pastikan port 80 dan 443 terbuka dari internet, jika server ini belum memiliki web server lain.
4. Dari server, periksa apakah alamatnya sudah dikenal:

    ```sh
    getent hosts riset.example.org
    ```

Jika alamat IP server Anda muncul, DNS-nya sudah siap. Perubahan DNS bisa memerlukan waktu beberapa jam.

!!! note "Catatan"

    HTTPS memerlukan nama domain. Alamat IP saja tidak bisa dipakai.
