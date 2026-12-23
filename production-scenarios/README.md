# Production incident scenarios

Kerjakan setiap skenario dengan pola: detect → triage → hypothesis → test → mitigate → verify → root cause → prevent → postmortem.

| ID | Incident | Skill utama | Starting clue |
|---|---|---|---|
| INC-001 | API returns 502 | Nginx, Service, endpoints | Inspect proxy and API connectivity |
| INC-002 | Database unavailable | MySQL, DNS, credentials | Check DB health and application logs |
| INC-003 | Pod CrashLoopBackOff | Kubernetes, logs, probes | `kubectl describe pod` and `kubectl logs --previous` |
| INC-004 | ImagePullBackOff | Registry, image tags | Inspect image name, tag, and pull events |
| INC-005 | Node disk pressure | Linux, container runtime | `df -h`, `du`, `journalctl` |
| INC-006 | High CPU / latency | Metrics, resource limits | Inspect CPU, memory, and request rate |
| INC-007 | Failed rollout | Deployment, rollback | `kubectl rollout status/history` |
| INC-008 | Data recovery | Backup, restore | Validate backup before restoring |

Skenario awal berupa briefing dan petunjuk investigasi. Fault injection dilakukan manual agar tidak merusak environment tanpa sengaja.
