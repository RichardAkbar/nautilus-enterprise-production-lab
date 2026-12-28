# DB-004-database-connection-pool-exhaustion

## 1. Gambaran Insiden

Simulasi gangguan Database & Data Management dalam lingkungan production-like.

## 2. Dampak Bisnis

- Aplikasi berpotensi gagal mengakses database.
- Transaksi pengguna dapat mengalami keterlambatan atau kegagalan.
- Integritas dan ketersediaan data dapat terdampak.

## 3. Gejala

- Ditemukan error pada database atau koneksi aplikasi.
- Kinerja database mengalami penurunan.
- Operasi baca atau tulis data dapat terganggu.

## 4. Lingkungan Lab

- Sistem Operasi: Ubuntu 24.04
- Platform: Database
- Kategori: Database & Data Management
- Tingkat Kesulitan: Intermediate

## 5. Tugas Engineer

1. Melakukan investigation terhadap database.
2. Mengidentifikasi komponen yang terdampak.
3. Mengumpulkan evidence dan menemukan root cause.
4. Melakukan remediation.
5. Memastikan database dan aplikasi kembali normal.

## 6. Menjalankan Lab

```bash
./setup.sh
./inject-fault.sh
./verify.sh
```

## 7. Kriteria Keberhasilan

- Root cause berhasil diidentifikasi.
- Remediation berhasil dilakukan.
- Koneksi dan operasi database kembali normal.
- Integritas data tetap terjaga.

> Catatan: Gunakan hanya pada lingkungan lab terisolasi dengan data dummy.
