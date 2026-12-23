# Operations runbook

## Start
```bash
cp .env.example .env
docker compose up --build -d
docker compose ps
```

## Verify
```bash
curl -fsS http://localhost:3000/health
curl -fsS http://localhost:3000/ready
curl -fsS http://localhost:3000/api/products
curl -fsS http://localhost:3000/metrics | head
```

## Logs
```bash
docker compose logs --tail=100 api
docker compose logs --tail=100 db
docker compose logs --tail=100 frontend
```

## Stop and cleanup
```bash
docker compose down
# Destructive: removes database volume too
docker compose down -v
```

Never use `down -v` when you need to preserve lab database data.
