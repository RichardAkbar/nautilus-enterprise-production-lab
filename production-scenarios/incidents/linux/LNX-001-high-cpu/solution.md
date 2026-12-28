# Solution — LNX-001 High CPU Usage

> Referensi instruktur. Cobalah menyelesaikan incident secara mandiri sebelum membaca panduan ini.

## 1. Petunjuk Investigation

Gunakan beberapa Linux commands berikut:

- uptime: memeriksa system load.
- top: memantau CPU utilization secara real-time.
- ps: mengidentifikasi process dengan CPU usage tertinggi.
- nice: memeriksa scheduling priority.
- kill: menghentikan process.

## 2. Investigation

### Gejala

Ditemukan sebuah process Bash menggunakan CPU secara abnormal.

### Evidence

| Parameter | Hasil |
|---|---|
| PID process abnormal | 2311 |
| Parent PID | 2309 |
| User | bob |
| Command | bash -c while true; do :; done |
| CPU Usage | 100% |
| Nice Value | 19 |
| Logical CPU | 16 |

### Hasil pemeriksaan

Command yang digunakan:

    uptime
    ps aux --sort=-%cpu | head -10
    top
    ps -p 2311 -o pid,ppid,user,%cpu,ni,stat,cmd

Process Bash ditemukan menggunakan CPU sebesar 100%.

Process tersebut menjalankan infinite loop tanpa jeda:

    while true; do :; done

## 3. Root Cause

Root Cause adalah process Bash yang menjalankan infinite loop secara terus-menerus.

Process tidak memiliki kondisi terminasi normal sehingga terus menggunakan CPU.

Nice value 19 menunjukkan process berjalan dengan scheduling priority rendah, tetapi tidak mencegah process menggunakan CPU secara berkelanjutan.

## 4. Remediation

Process abnormal dihentikan menggunakan SIGTERM.

Command:

    kill -TERM 2311

Setelah proses penghentian, dilakukan pemeriksaan ulang:

    sleep 2
    ps -p 2311 -o pid,ppid,user,%cpu,stat,cmd

Hasil:

PID 2311 tidak ditemukan.

## 5. Verification

Verification dilakukan menggunakan:

    ./verify.sh

Hasil pemeriksaan:

- Process simulasi sudah berhenti.
- PID sebelumnya berhasil diidentifikasi.
- Tidak ditemukan process simulasi yang masih berjalan.
- Pemeriksaan system load berhasil dilakukan.

Status: PASS

## 6. Root Cause Analysis (RCA)

### Penyebab Utama

Infinite loop pada Bash process menyebabkan penggunaan CPU secara terus-menerus.

### Dampak Insiden

Satu logical CPU digunakan secara penuh oleh process simulasi.

Jika kondisi serupa terjadi pada production, process lain berpotensi mengalami keterlambatan memperoleh CPU.

### Faktor Pendukung

- Tidak terdapat kondisi terminasi pada infinite loop.
- Process terus berjalan tanpa mekanisme pembatasan internal.
- Monitoring process diperlukan untuk mendeteksi penggunaan resource abnormal.

### Tindakan Perbaikan

Mengidentifikasi PID dan menghentikan process menggunakan SIGTERM.

### Tindakan Pencegahan

- Menghindari infinite loop tanpa exit condition.
- Menerapkan timeout pada process yang membutuhkan batas waktu.
- Memantau CPU utilization menggunakan monitoring tools.
- Melakukan investigation terhadap process dengan CPU usage abnormal.

## 7. Pembelajaran

Melalui incident ini, engineer mempelajari:

- Cara membaca system load.
- Cara mengidentifikasi process dengan CPU usage tertinggi.
- Cara memahami PID dan PPID.
- Cara memahami Linux scheduling priority.
- Cara melakukan process termination menggunakan SIGTERM.
- Cara memverifikasi hasil remediation.
