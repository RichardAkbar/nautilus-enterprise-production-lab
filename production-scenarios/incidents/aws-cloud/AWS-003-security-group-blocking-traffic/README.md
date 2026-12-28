# AWS-003-security-group-blocking-traffic

## 1. Gambaran Insiden

Simulasi gangguan AWS & Cloud Infrastructure dalam lingkungan production-like.

## 2. Dampak Bisnis

- Ketersediaan layanan cloud berpotensi terganggu.
- Aplikasi dapat mengalami kegagalan akses.
- Infrastruktur dan layanan yang bergantung pada komponen terdampak dapat terganggu.

## 3. Gejala

- Ditemukan kondisi resource atau layanan AWS yang tidak normal.
- Muncul error pada komponen infrastruktur cloud.
- Kinerja atau ketersediaan aplikasi mengalami penurunan.

## 4. Lingkungan Lab

- Platform: Amazon Web Services (AWS)
- Kategori: AWS & Cloud Infrastructure
- Tingkat Kesulitan: Intermediate

## 5. Tugas Engineer

1. Melakukan investigation terhadap layanan AWS.
2. Mengidentifikasi resource yang terdampak.
3. Mengumpulkan evidence dan menemukan root cause.
4. Melakukan remediation.
5. Memastikan layanan cloud kembali normal.

## 6. Menjalankan Lab

```bash
./setup.sh
./inject-fault.sh
./verify.sh
```

## 7. Kriteria Keberhasilan

- Root cause berhasil diidentifikasi.
- Remediation berhasil dilakukan.
- Resource dan layanan AWS berhasil diverifikasi.

> Catatan: Gunakan AWS Sandbox atau akun lab terisolasi. Jangan melakukan fault injection pada resource production.
