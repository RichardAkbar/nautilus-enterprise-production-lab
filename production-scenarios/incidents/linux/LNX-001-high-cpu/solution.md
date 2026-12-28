# Solution — LNX-001 High CPU Usage

> Referensi instruktur. Peserta sebaiknya menyelesaikan investigation sebelum membaca panduan ini.

## 1. Incident Overview

| Parameter | Detail |
|---|---|
| Incident ID | INC-2026-001 |
| Severity | P2 |
| Service | Enterprise Web Application |
| Host | node01 |
| Application Port | 8081 |
| Category | Linux / CPU Performance |

## 2. Investigation

### Gejala

Application mengalami peningkatan CPU utilization disertai peningkatan HTTP response time.

### Investigation Commands

```bash
uptime
top
ps -eo pid,ppid,user,%cpu,%mem,stat,cmd --sort=-%cpu | head -10
pgrep -af load-generator
```

### Evidence Aktual

| Parameter | Baseline | Saat Incident |
|---|---:|---:|
| Application CPU | 0.0% | Sekitar 99% |
| Health response time | 0.503 ms | Sekitar 30–88 ms |
| HTTP status | 200 | 200 |
| Available memory | Sekitar 50 GiB | Sekitar 51 GiB |
| Load generator workers | Tidak aktif | 3 workers |

Evidence tambahan:
- Application PID: 5237.
- Load generator PID: 6127.
- Timeout wrapper PID: 6125.
- Workload endpoint: `/work?iterations=200000`.
- Request `/work` tercatat: 4.793.

## 3. Root Cause Analysis

Root Cause adalah workload CPU-intensive yang dikirim secara berulang ke endpoint `/work`.

Load generator menjalankan tiga concurrent workers. Setiap worker mengirim request ke `/work?iterations=200000`.

Endpoint menjalankan SHA-256 hashing sebanyak 200.000 iterasi per request. Akumulasi workload menyebabkan application menggunakan CPU mendekati 100% dan meningkatkan latency.

### Mengapa Host Tidak Mengalami CPU Saturation Total?

Application menggunakan hampir satu logical CPU secara penuh, tetapi kapasitas CPU host secara keseluruhan masih tersedia.

### Mengapa Health Check Tetap HTTP 200?

Health endpoint masih dapat merespons HTTP 200. Namun, status tersebut hanya membuktikan endpoint berhasil merespons, bukan bahwa performance application normal.

## 4. Recommended Remediation

Prioritas utama adalah menghentikan sumber workload, bukan menghentikan application.

Identifikasi process:

```bash
ps -eo pid,ppid,user,%cpu,stat,cmd --sort=-%cpu | head -10
pgrep -af load-generator
```

Setelah memastikan PID load generator:

```bash
kill -TERM <LOAD_GENERATOR_PID>
```

Verifikasi:

```bash
pgrep -af load-generator
ps -p 5237 -o pid,ppid,user,%cpu,stat,cmd
```

Pastikan load generator berhenti dan application tetap berjalan.

**Catatan:** Ini merupakan recommended remediation. Pada simulasi aktual, peserta tidak melakukan manual termination. Workload berhenti otomatis setelah timeout.

## 5. Recovery dan Verification Aktual

Load generator dikonfigurasi berjalan sekitar 240 detik dengan timeout wrapper sekitar 245 detik.

| Parameter | Hasil |
|---|---|
| Application PID | 5237 tetap berjalan |
| Application CPU | 0.0% saat pemeriksaan |
| Health endpoint | HTTP 200 |
| Recovery response time | Sekitar 0.528 ms |
| Load generator | Tidak ditemukan process aktif |
| Application restart | Tidak dilakukan |

Verification command:

```bash
APP_PORT=8081 ./verify.sh
```

Hasil aktual:
- Application process berjalan.
- Health endpoint mengembalikan HTTP 200.
- Load generator sudah berhenti.
- Tidak ditemukan load generator aktif.
- Verification selesai dengan status PASS.

**Recovery classification: Automatic workload expiration.**

Recovery terjadi karena timeout menghentikan workload generator, bukan karena manual remediation.

## 6. Preventive Actions

1. Terapkan rate limiting pada endpoint CPU-intensive.
2. Batasi concurrency dan request volume.
3. Terapkan timeout untuk workload berdurasi panjang.
4. Gunakan CPU resource limits sesuai kebutuhan.
5. Monitor CPU utilization per process.
6. Tambahkan latency threshold pada monitoring.
7. Evaluasi endpoint yang memungkinkan komputasi berat.
8. Pertimbangkan background processing untuk pekerjaan komputasi panjang.

## 7. Lessons Learned

- Mengidentifikasi process dengan CPU utilization tertinggi.
- Memahami hubungan PID dan PPID.
- Membedakan application CPU saturation dan host CPU saturation.
- Mengukur HTTP response time menggunakan curl.
- Memahami bahwa HTTP 200 tidak selalu berarti performance normal.
- Mengidentifikasi workload sebagai sumber masalah.
- Menghentikan sumber workload tanpa menghentikan application.
- Melakukan post-recovery verification.

## 8. Instructor Notes

Root Cause utama adalah repeated CPU-intensive HTTP workload yang dikirim oleh tiga concurrent workers ke endpoint `/work`.

Peserta diharapkan menemukan hubungan antara application CPU utilization, repeated HTTP requests, endpoint `/work`, dan response time degradation.

Jangan memberikan Root Cause kepada peserta sebelum investigation selesai.

