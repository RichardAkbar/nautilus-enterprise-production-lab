# Architecture overview

## Request flow
Customer/browser → Nginx frontend/reverse proxy → Node.js API → MySQL.

Prometheus scrapes API metrics. In Kubernetes, Deployments maintain desired replicas, Services provide stable discovery, probes gate traffic/restarts, and PVC persists database files.

## Components
- Frontend: static HTML served by Nginx.
- API: Node.js + Express REST service.
- Database: MySQL 8.4 with seeded demo catalog and orders.
- Observability: Prometheus scraping `/metrics`.
- Delivery: Jenkins pipeline starter.
- Infrastructure: Kubernetes manifests, Terraform starter, Ansible playbook.

## Important limitation
The initial Compose stack is the easiest fully wired baseline. Kubernetes manifests are learning starters and require a cluster, an image build/load/push step, and storage class. Ingress requires an installed controller. Terraform and Ansible require environment-specific inputs.
