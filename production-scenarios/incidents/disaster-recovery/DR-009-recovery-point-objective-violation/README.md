# DR-009-recovery-point-objective-violation

## Gambaran Incident
Simulasi gangguan Backup, Disaster Recovery, dan Incident Management.

## Dampak Bisnis
Gangguan dapat menyebabkan kehilangan data, memperpanjang downtime, dan menghambat pemulihan layanan.

## Gejala
- Backup job gagal atau tidak tersedia.
- Proses restore mengalami kegagalan.
- Data atau persistent volume tidak dapat diakses.
- Target Recovery Time Objective (RTO) atau Recovery Point Objective (RPO) tidak tercapai.
- Layanan belum pulih sepenuhnya setelah incident.

## Environment
- Linux
- Database
- Docker
- Kubernetes
- Persistent Volumes
- AWS S3
- Backup Utilities
- Monitoring dan Logging

## Tugas Engineer
1. Mengidentifikasi gejala dan dampak incident.
2. Memeriksa backup, storage, dan recovery process.
3. Melakukan investigation.
4. Menemukan Root Cause.
5. Menjalankan remediation dan recovery.
6. Memverifikasi integritas data dan ketersediaan layanan.
7. Mendokumentasikan hasil incident response.

## Acceptance Criteria
- Root Cause berhasil ditemukan.
- Data dan layanan berhasil dipulihkan sesuai skenario.
- Integritas data berhasil diverifikasi.
- RTO dan RPO dievaluasi.
- Dokumentasi incident dan RCA tersedia.

## Status
Struktur dokumentasi dibuat. Simulasi fault dan verification spesifik belum diimplementasikan.
