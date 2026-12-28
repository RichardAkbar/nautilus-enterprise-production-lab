# K8S-005-ingress-routing-failure

## 1. Incident Overview
Kubernetes production incident simulation.

## 2. Business Impact
- Application availability may be affected.
- Workloads may become unavailable.
- Dependent services may experience disruption.

## 3. Symptoms
- Abnormal Kubernetes resource status.
- Pod, Node, Service, or Deployment issues.
- Application health may be degraded.

## 4. Lab Environment
- Platform: Kubernetes
- OS: Ubuntu 24.04
- Category: Kubernetes
- Difficulty: Intermediate

## 5. Tasks
1. Investigate Kubernetes resources.
2. Identify the affected component.
3. Determine the root cause.
4. Perform remediation.
5. Verify workload recovery.

## 6. Execution

```bash
./setup.sh
./inject-fault.sh
./verify.sh
```

## 7. Acceptance Criteria
- Root cause identified.
- Remediation completed.
- Kubernetes workload recovery verified.

> Safety: Use only in an isolated Kubernetes lab.
