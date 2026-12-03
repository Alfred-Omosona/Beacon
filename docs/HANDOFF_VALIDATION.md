# Developer verification

Verified on 3 December 2026 using Docker Engine in Ubuntu/WSL, Linux amd64.

- `docker build -t beacon:handoff .`: passed; all four application tests ran inside the required test stage.
- `bash scripts/verify-handoff.sh`: passed.
- Container ran non-root with a read-only filesystem, all Linux capabilities dropped, no-new-privileges, 256 MiB memory limit and 0.5 CPU limit.
- Homepage, health, release metadata, request ID and unknown-route behavior matched the contract.
- Development dependency supertest was absent from the runtime image
- SIGTERM stopped the process with exit code 0 within the 15-second container stop timeout.
- An intentionally failing test in an isolated temporary build context blocked final-image creation.
- npm reported zero dependency vulnerabilities during this build. This is time-bound dependency-audit output, not a full image/security assessment.

Not verified: AWS deployment, GitHub-hosted CI for this branch, domain/TLS, Terraform, Kubernetes, load targets, sustained availability or hung-request shutdown. Those remain exercises. WSL printed a user-systemd-session warning; Docker worked, but investigate that warning before depending on user services.

Reproduce from the repository root:

```bash
docker build -t beacon:handoff .
bash scripts/verify-handoff.sh
```
