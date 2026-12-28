# LNX-009-file-descriptor-exhaustion

## Incident Overview
Production incident simulation for LNX-009-file-descriptor-exhaustion.

## Business Impact
- Potential service degradation.
- Application or infrastructure availability may be affected.

## Symptoms
- Abnormal system behavior.
- Potential resource or service disruption.

## Lab Environment
- OS: Ubuntu 24.04
- Category: Linux & System Administration

## Tasks
1. Investigate the incident.
2. Identify the root cause.
3. Perform remediation.
4. Verify service recovery.

## Execution
```bash
./setup.sh
./inject-fault.sh
./verify.sh
```

## Acceptance Criteria
- Root cause identified.
- Remediation completed.
- System condition verified.
