# NET-002-network-connectivity-failure

## 1. Incident Overview
Networking and Load Balancing production incident simulation.

## 2. Business Impact
- Application connectivity may be disrupted.
- Users may experience service unavailability.
- Requests may fail or experience delays.

## 3. Symptoms
- Network communication problems.
- Connection failures or abnormal HTTP responses.
- Potential load balancer or backend health issues.

## 4. Lab Environment
- OS: Ubuntu 24.04
- Category: Networking & Load Balancing
- Difficulty: Beginner–Intermediate

## 5. Tasks
1. Investigate network connectivity.
2. Identify the affected component.
3. Determine the root cause.
4. Perform remediation.
5. Verify network and application recovery.

## 6. Execution

```bash
./setup.sh
./inject-fault.sh
./verify.sh
```

## 7. Acceptance Criteria
- Root cause identified.
- Remediation completed.
- Connectivity and service recovery verified.

> Safety: Use only in an isolated lab environment.
