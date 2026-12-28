# LNX-001 — High CPU Usage

## 1. Gambaran Insiden

Application server mengalami peningkatan CPU utilization akibat sebuah process Bash yang menjalankan infinite loop.

## 2. Dampak Bisnis

- Resource CPU mengalami peningkatan penggunaan.
- Response time aplikasi berpotensi meningkat.
- Process lain dapat mengalami keterlambatan memperoleh CPU.
- Availability layanan dapat terdampak jika kondisi berlangsung lama.

## 3. Gejala

- CPU usage salah satu process mencapai 100%.
- Ditemukan process Bash dengan penggunaan CPU tinggi.
- System load dapat mengalami peningkatan.

## 4. Lingkungan Lab

- Sistem Operasi: Ubuntu 24.04
- User: bob
- Tools: Bash, ps, top, uptime, nice, timeout
- Resource: Linux logical CPU

## 5. Tugas Engineer

1. Memeriksa system load.
2. Mengidentifikasi process dengan CPU tertinggi.
3. Memeriksa PID, user, command, dan scheduling priority.
4. Menentukan Root Cause.
5. Menghentikan process abnormal secara aman.
6. Memastikan process sudah tidak berjalan.

## 6. Menjalankan Lab

Jalankan dari direktori incident:

    ./setup.sh
    ./inject-fault.sh

Lakukan investigation:

    uptime
    ps aux --sort=-%cpu | head -10
    top

Setelah menemukan process simulasi:

    kill -TERM <PID>

Jalankan verification:

    ./verify.sh

## 7. Kriteria Keberhasilan

- Process abnormal berhasil diidentifikasi.
- Root Cause dapat dijelaskan berdasarkan evidence.
- Process berhasil dihentikan.
- Verification menunjukkan process simulasi sudah tidak berjalan.

## 8. Safety

- Simulasi berjalan sebagai user biasa.
- Tidak memerlukan sudo.
- Tidak mengubah service sistem.
- Process memiliki batas waktu otomatis 180 detik.
