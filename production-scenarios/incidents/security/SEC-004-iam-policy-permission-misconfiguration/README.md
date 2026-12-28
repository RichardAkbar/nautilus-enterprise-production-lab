# SEC-004-iam-policy-permission-misconfiguration

## Gambaran Incident
Simulasi gangguan keamanan pada lingkungan infrastruktur dan aplikasi.

## Dampak Bisnis
Incident dapat menyebabkan akses tidak sah, kebocoran informasi, gangguan layanan, atau peningkatan risiko keamanan.

## Gejala
- Authentication atau authorization mengalami kegagalan.
- Terdapat konfigurasi permission yang tidak sesuai.
- Secrets berpotensi terekspos.
- Security scanning menemukan vulnerability.
- Komponen keamanan menunjukkan kondisi tidak normal.

## Environment
- Linux
- SSH
- IAM
- Docker
- Kubernetes
- TLS
- HashiCorp Vault
- Security Scanner

## Tugas Engineer
1. Mengidentifikasi gejala dan potensi risiko keamanan.
2. Memeriksa konfigurasi dan access control.
3. Melakukan investigation secara aman.
4. Menemukan Root Cause.
5. Melakukan remediation.
6. Memastikan konfigurasi keamanan kembali sesuai.

## Acceptance Criteria
- Root Cause berhasil ditemukan.
- Remediation dilakukan tanpa merusak layanan.
- Akses yang tidak sah berhasil dicegah.
- Verification menunjukkan konfigurasi aman.

## Status
Struktur dokumentasi dibuat. Simulasi fault dan verification spesifik belum diimplementasikan.
