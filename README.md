# Nautilus Enterprise Production Lab

Laboratorium simulasi production untuk belajar DevOps, Cloud, Kubernetes, Infrastructure, Security, Observability, dan SRE menggunakan skenario perusahaan fiktif Nautilus Technology.

> Ini adalah **production-like lab**, bukan production sungguhan. Gunakan kredensial dummy dan sandbox. Jangan memasukkan secret atau data pelanggan asli.

## Apa yang tersedia
- Aplikasi e-commerce mini: frontend statis, backend REST API, MySQL, health/readiness endpoints.
- Docker Compose untuk menjalankan stack lokal.
- Kubernetes manifests untuk namespace, ConfigMap, Secret contoh, Deployment, Service, probes, PVC, dan Ingress.
- Monitoring dasar dengan Prometheus.
- Jenkins pipeline contoh.
- Terraform AWS starter dan Ansible playbook starter.
- Production scenarios, runbooks, dan checklist validasi.

## Quick start (Docker Playground / Linux dengan Docker Compose)
```bash
git clone <URL-REPOSITORY-ANDA>
cd nautilus-enterprise-production-lab
./scripts/bootstrap.sh
```
Buka:
- Frontend: http://localhost:8080
- API health: http://localhost:3000/health
- API readiness: http://localhost:3000/ready
- API products: http://localhost:3000/api/products
- Prometheus: http://localhost:9090

Jika Docker Compose tidak tersedia, jalankan:
```bash
docker compose up --build -d
docker compose ps
docker compose logs -f api
```

## Repository map
```text
applications/       Source code frontend dan backend
infrastructure/     Docker, Kubernetes, Terraform, Ansible, networking
platform/           CI/CD, monitoring, security starter
production-scenarios/ Incident simulations dan runbooks
scripts/            Helper scripts
documentation/      Architecture, operations, troubleshooting
```

## Tahapan penggunaan
1. Jalankan aplikasi baseline dan pahami alur request.
2. Deploy dengan Docker Compose.
3. Deploy ke Kubernetes dan verifikasi probes, Services, PVC, dan Ingress.
4. Tambahkan CI/CD dan GitOps.
5. Integrasikan monitoring, logging, secrets, dan security scanning.
6. Kerjakan incident scenarios satu per satu; jangan langsung membaca bagian expected outcome sebelum investigasi.

## Catatan KodeKloud
Playground KodeKloud dapat memiliki batasan akses, image registry, privilege, resource, dan durasi sesi. Gunakan folder sesuai environment. `bootstrap.sh` menyiapkan stack Docker Compose; Terraform AWS dan Ansible memerlukan kredensial/host yang disediakan secara terpisah. Tidak ada script yang otomatis membuat resource cloud berbayar.

## Keamanan
- Semua password dalam file ini adalah nilai lokal/dummy.
- Ganti seluruh nilai contoh sebelum penggunaan di environment yang memiliki akses nyata.
- Jangan commit `.env`, kubeconfig, private key, token, atau kredensial cloud.
