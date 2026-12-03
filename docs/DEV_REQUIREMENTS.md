# Developer contract: Release Beacon 1.0

## Build and runtime

| Item | Contract |
|---|---|
| Runtime | Node.js 22.x; evaluate an LTS upgrade before April 2027 |
| Install | npm ci using committed package-lock.json |
| Test | npm test |
| Build | No application compilation; container packaging only |
| Start | npm start, or equivalent direct node src/server.js |
| Listen | 0.0.0.0:3000 by default |
| Baseline platform | Linux amd64; other architectures need separate verification |
| Files | package.json, package-lock.json, src/, public/; test/ for testing |
| Dependencies | Express; no external APIs or database |
| Storage | Stateless; no required writable filesystem or persistent volume |
| Secrets | None required by the application |

## Configuration

| Variable | Default | Deployment setting |
|---|---|---|
| PORT | 3000 | Valid integer 1-65535 |
| APP_ENV | local | staging or production |
| RELEASE_SHA | dev | Exact Git source commit used to build the image |
| NODE_ENV | unset locally | production in supplied image |

The process reads environment variables, not .env files automatically. .env.example documents configuration; supply it through your shell/container/deployment. Never display secrets in release metadata.

## HTTP contract

| Method/path | Expected result |
|---|---|
| GET / | 200 HTML, human-visible release page |
| GET /health | 200 JSON: status=ok, service=release-beacon, uptimeSeconds |
| GET /api/info | 200 JSON: service, environment, release, nodeVersion |
| GET unknown path | 404 JSON: error=not_found and path |

Responses include generated X-Request-ID values for correlating access logs. JSON logs go to stdout, errors to stderr. Request completion logs include method, status, durationMs and requestId; they omit request bodies, headers and query values.

With no downstream dependencies, /health can serve both liveness and readiness. Revisit this if dependencies are added. Docker HEALTHCHECK alone does not restart unhealthy containers; Kubernetes ignores Dockerfile health checks and requires explicit probes.

## Operations contract

- SIGTERM/SIGINT stop new connections and drain in-flight requests. A 10-second deadline forces exit on a stuck drain. Set platform termination grace to at least 15 seconds.
- Run non-root. Read-only filesystem and dropped Linux capabilities should work; verify them.
- Candidate starting request: 100m CPU / 128Mi memory; candidate limit: 500m / 256Mi. These are unmeasured starting points, not capacity claims.
- TLS terminates at reverse proxy/load balancer; internal app traffic is HTTP. Final public entry point is HTTPS/443. Expose 80 for redirect/certificate needs, not port 3000.
- No migrations or application backups for v1. Preserve code, deployment configuration, state and evidence. Terraform state may contain sensitive data.
- Rollback restores a known-good image digest and matching configuration, then runs all smoke checks. Do not rebuild an old tag and assume it is identical.
- Retain current and previous known-good images; bound registry storage and log retention.

## Known limitations

Public service; no login, authorization, customer data or uptime history. /api/info deliberately exposes runtime version for training; assess removing it in a real public service. Unit tests do not establish performance or security. One EC2 host is not highly available. Review dependency vulnerabilities at release time.

For a defect, report source SHA, image digest, environment, expected/actual behavior, timestamp, reproduction and sanitized logs. Developers fix application behavior; platform engineers fix deployment behavior; both investigate ambiguous cases.
