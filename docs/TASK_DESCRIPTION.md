# NSD-101: deliver Release Beacon

## Business scenario

Northstar Dispatch is a fictional logistics company. Its developers have finished a small release-status website. The operations manager needs a secure URL that shows the deployed commit and environment. A previous manual deployment used the wrong image, so traceability and rollback are release requirements.

You are the junior platform engineer. The assistant acts as developer and technical reviewer. Use your second GitHub account as the delivery engineer. This is a simulation; do not describe it as paid employment or real customer production on your CV.

## Constraints

- Total AWS lab allowance: USD 100, subject to account credit eligibility. Domain registration may require separate payment.
- Linux/Ubuntu is the operating environment. Use WSL2 locally and keep Linux tooling inside Linux.
- One AWS region; choose it after checking price and availability.
- No real customer information, payment handling or personal data.
- First deployment: one EC2 instance and Docker. This has a single point of failure.
- Learn Kubernetes locally before creating a short-lived EKS cluster.
- Use synthetic traffic. Cost alerts do not cap spending.

## Release gates

1. Reproducible tests/build from a fresh checkout.
2. Container runs non-root, responds on port 3000 and stops cleanly.
3. PR checks block failed tests; production changes go through review.
4. Build one image per release; record its digest and promote that same image.
5. Infrastructure reproducible using Terraform with remote state, locking, encryption and restricted access.
6. Scoped AWS roles and GitHub OIDC; no persistent AWS keys in GitHub.
7. Custom domain resolves; HTTPS works and HTTP redirects to HTTPS.
8. Runtime configuration identifies environment and source commit correctly.
9. Failed deployments have a tested path back to the last known-good version.
10. Smoke tests exercise /, /health and /api/info and compare the expected release.
11. Logs, external availability checks and resource metrics support diagnosis; demonstrate an alert.
12. Demonstrate rollback and teardown, including checking for remaining billable resources.
13. Locally demonstrate Kubernetes rollout, probes, resource requests/limits, restricted security context, scaling and recovery from a deleted pod.
14. Document differences between this affordable lab and resilient production architecture.

## Learning targets, not promises

Aim for 99.5% availability during explicitly scheduled demo windows, p95 response time below 500 ms at 10 requests/second for five minutes, and release rollback below five minutes. These are proposed synthetic targets, not measured capacity or an SLA. Record machine size, concurrency, test location, traffic and results. Cloud teardown windows are outside demo windows.

## Deferred business change: NSD-201

After NSD-101, developers can supply a PostgreSQL persistence feature. Its handoff must include schema migrations, compatibility strategy, connection/secret requirements, seed data, retention and backup/restore tests. Do not invent a database dependency for this stateless service. Image rollback does not undo schema changes. Database operations are an important second assignment, not completed by this one.
