# TFR-007-provider-configuration-error

## 1. Gambaran Insiden

Simulasi gangguan Terraform dan Infrastructure as Code dalam lingkungan production-like.

## 2. Dampak Bisnis

- Provisioning atau perubahan infrastruktur dapat gagal.
- Deployment dapat tertunda.
- Kondisi infrastruktur aktual dapat berbeda dari konfigurasi yang diharapkan.

## 3. Gejala

- Terraform menampilkan error saat menjalankan perintah.
- State atau konfigurasi resource menunjukkan kondisi tidak normal.
- Proses pengelolaan infrastruktur mengalami gangguan.

## 4. Lingkungan Lab

- Platform: Terraform
- Kategori: Infrastructure as Code
- Tingkat Kesulitan: Intermediate

## 5. Tugas Engineer

1. Melakukan investigation terhadap konfigurasi Terraform.
2. Memeriksa state, provider, module, dan dependency.
3. Mengumpulkan evidence dan menemukan root cause.
4. Melakukan remediation dengan aman.
5. Memastikan konfigurasi dan infrastruktur kembali sesuai.

## 6. Menjalankan Lab

```bash
./setup.sh
./inject-fault.sh
./verify.sh
```

## 7. Kriteria Keberhasilan

- Root cause berhasil diidentifikasi.
- Remediation berhasil dilakukan.
- Terraform plan dapat dievaluasi dengan benar.
- Kondisi state dan resource berhasil diverifikasi.

> Catatan: Gunakan hanya pada lingkungan lab terisolasi. Jangan melakukan fault injection terhadap state atau infrastruktur production.
