# NET-002-network-connectivity-failure

## 1. Gambaran Insiden

Simulasi gangguan pada kategori networking dalam lingkungan production-like.

## 2. Dampak Bisnis

- Ketersediaan aplikasi atau layanan berpotensi terganggu.
- Pengguna dapat mengalami kegagalan akses.
- Layanan yang bergantung pada komponen terdampak dapat mengalami gangguan.

## 3. Gejala

- Ditemukan kondisi resource atau service yang tidak normal.
- Muncul error pada komponen terkait.
- Kinerja atau ketersediaan aplikasi mengalami penurunan.

## 4. Lingkungan Lab

- Sistem Operasi: Ubuntu 24.04
- Kategori: networking
- Tingkat Kesulitan: Intermediate

## 5. Tugas Engineer

1. Melakukan investigation terhadap insiden.
2. Mengidentifikasi komponen yang terdampak.
3. Mengumpulkan evidence dan menemukan root cause.
4. Melakukan remediation.
5. Memastikan layanan kembali normal.

## 6. Menjalankan Lab

```bash
./setup.sh
./inject-fault.sh
./verify.sh
```

## 7. Kriteria Keberhasilan

- Root cause berhasil diidentifikasi.
- Remediation berhasil dilakukan.
- Kondisi layanan berhasil diverifikasi.

> Catatan: Gunakan hanya pada lingkungan lab yang terisolasi.
