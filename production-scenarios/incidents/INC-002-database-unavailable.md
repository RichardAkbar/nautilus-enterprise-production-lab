# INC-002 — Database unavailable

## Mission
Restore database connectivity while preserving persistent data.

## Investigate
```bash
docker compose ps
docker compose logs --tail=150 db api
docker compose exec api node -e "fetch('http://127.0.0.1:3000/ready').then(async r=>console.log(r.status,await r.text()))"
```
Check DB hostname, port, credentials, service health, storage capacity, and database logs. Do not remove volumes as a first response.

## Completion criteria
`/ready` reports `database: connected`; products and orders endpoints work; database volume remains intact.
