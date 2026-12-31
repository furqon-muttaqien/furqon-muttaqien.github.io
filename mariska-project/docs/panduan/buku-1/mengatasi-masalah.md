---
untuk: Pengelola server
---

# Mengatasi masalah

## Masalah saat memasang

<!-- lebar: 40 60 -->
| Yang terlihat | Yang dilakukan |
| --- | --- |
| Mariska dipasang di Linux | Anda menjalankannya di luar Ubuntu. Di Windows, buka Ubuntu lebih dulu. |
| Ruang kosong tinggal ... GB | Kosongkan ruang sampai minimal 5 GB, lalu ulangi. |
| Docker tidak bisa diunduh, atau Mariska tidak bisa diunduh | Periksa internet. Matikan VPN, lalu ulangi bash mariska.sh. |
| Docker terpasang, tetapi tidak menyala | Lihat sebabnya dengan sudo service docker status. |
| Pengguna ini belum boleh memakai Docker | Tutup Ubuntu atau keluar dari SSH, masuk lagi, lalu ulangi. |
| ... bukan nama domain | Tulis nama domainnya saja, misalnya riset.example.org, bukan alamat IP. |
| Folder sudah ada dan isinya bukan pemasangan Mariska | Pindahkan folder ~/mariska yang lama, lalu ulangi. |
| Folder ini ada di drive Windows | Pasang di folder rumah Ubuntu, bukan di /mnt/c. |

## Masalah setelah terpasang

<!-- lebar: 40 60 -->
| Yang terlihat | Yang dilakukan |
| --- | --- |
| Situs tidak terbuka | Jalankan ./mariska status, lalu ./mariska mulai. |
| Situs masih tertutup setelah pembaruan | Jalankan ./mariska pasang, atau ./mariska kembalikan. |
| Situs masih tertutup setelah pemulihan | Ulangi ./mariska cadangan pulihkan. |
| Browser memperingatkan sertifikatnya | Periksa DNS dan port 80 serta 443, lalu lihat ./mariska catatan. |
| Unggahan besar gagal di belakang Nginx | Naikkan client_max_body_size menjadi 60m dan proxy_read_timeout menjadi 180s. |
| Semua orang terkunci saat satu orang salah kata sandi | Web server di depan belum mengirim X-Real-IP yang benar. |
| Peringatan cadangan di Dasbor | Jalankan ./mariska cadangan buat, lalu baca pesannya. Biasanya ruangnya habis. |

## Tidak ada Reader yang bisa masuk

Pakai cara ini jika semua Reader lupa kata sandi atau kehilangan ponselnya.

```sh
cd ~/mariska
./mariska artisan akun:pulihkan EMAIL
```

1. Ganti EMAIL dengan email akun Reader yang ingin dipulihkan.
2. Ikuti petunjuk di layar, lalu masuk ke Ruang Kerja dan pasang lagi verifikasi dua langkah.

!!! note "Catatan"

    Selama masih ada Reader lain yang bisa masuk, pakai **Atur ulang akses** di menu **Akun**. Caranya ada di [Buku 6](../buku-6/index.md).
