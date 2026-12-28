# OBS-010-alertmanager-notification-failure

## Gambaran Incident
Simulasi gangguan pada sistem Monitoring, Logging, dan Observability.

## Dampak Bisnis
Gangguan dapat mengurangi visibilitas kondisi infrastruktur dan aplikasi, memperlambat detection, serta menghambat incident response.

## Gejala
- Metrics atau logs tidak tersedia.
- Dashboard atau monitoring target mengalami gangguan.
- Alert tidak terkirim atau tidak terpicu.
- Komponen observability menunjukkan kondisi tidak normal.

## Environment
- Prometheus
- Grafana
- Node Exporter
- Fluent Bit
- Elasticsearch
- Kibana
- Alertmanager

## Tugas Engineer
1. Mengidentifikasi gejala incident.
2. Memeriksa komponen monitoring dan logging.
3. Melakukan investigation.
4. Menemukan Root Cause.
5. Melakukan remediation.
6. Memastikan metrics, logs, dan alert kembali berfungsi.

## Acceptance Criteria
- Root Cause berhasil ditemukan.
- Remediation berhasil dilakukan.
- Data monitoring atau logging kembali tersedia.
- Verification menunjukkan sistem berfungsi normal.

## Status
Struktur dokumentasi dibuat. Simulasi fault dan verification spesifik belum diimplementasikan.
