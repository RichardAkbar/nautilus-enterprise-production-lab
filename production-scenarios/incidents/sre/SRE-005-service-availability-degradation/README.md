# SRE-005-service-availability-degradation

## Gambaran Incident
Simulasi gangguan performance dan reliability pada lingkungan production.

## Dampak Bisnis
Gangguan dapat meningkatkan response time, mengurangi availability, mengganggu pengalaman pengguna, dan menyebabkan pelanggaran Service Level Objective (SLO).

## Gejala
- CPU, memory, atau disk I/O menunjukkan penggunaan tidak normal.
- Response time aplikasi meningkat.
- HTTP 5xx error meningkat.
- Koneksi atau kapasitas resource mengalami saturation.
- Availability layanan menurun.

## Environment
- Linux
- Docker
- Kubernetes
- Prometheus
- Grafana
- Nginx
- Application Services

## Tugas Engineer
1. Mengidentifikasi gejala dan dampak incident.
2. Memeriksa metrics dan application logs.
3. Melakukan performance investigation.
4. Menemukan Root Cause.
5. Melakukan remediation.
6. Memverifikasi availability dan performance.
7. Mengevaluasi dampak terhadap SLO.

## Acceptance Criteria
- Root Cause berhasil ditemukan.
- Remediation berhasil dilakukan.
- Performance atau availability kembali sesuai target.
- Verification menunjukkan layanan berjalan normal.

## Status
Struktur dokumentasi dibuat. Simulasi fault dan verification spesifik belum diimplementasikan.
