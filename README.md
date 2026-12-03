# Release Beacon: developer handoff

A fictional logistics company, Northstar Dispatch, needs a public release-status website. Operations staff use it to see which release and environment are running. You are the engineer responsible for delivering it safely on AWS.

This is a production-shaped learning service, not an existing commercial production system. It has no customer data, authentication, database or persistent state. It is deliberately small so infrastructure failures are understandable.

## Start here

1. Read [the assignment](docs/TASK_DESCRIPTION.md).
2. Read [the developer contract](docs/DEV_REQUIREMENTS.md).
3. Follow [the ordered lab](docs/LEARNING_PATH.md).
4. Record results in [the evidence template](docs/EVIDENCE.md).

## Run locally

Use Node.js 22.x and npm. Schedule a supported-runtime upgrade before Node 22 reaches end of life.

```bash
npm ci
npm test
npm start
```

Open http://localhost:3000. Check /health and /api/info.

```bash
docker build -t beacon:local .
docker run --rm --name beacon -p 127.0.0.1:3000:3000 -e APP_ENV=local -e RELEASE_SHA=local beacon:local
```

The Dockerfile includes a test stage that the final image explicitly depends on, production dependencies, a non-root user, and a direct Node process to receive SIGTERM. The existing GitHub Actions workflow tests/builds pull requests and publishes main-branch images to GHCR. It does not deploy to AWS. Base tags such as node:22-alpine and action major-version tags are mutable: pin reviewed digests/commit SHAs as a platform exercise.

## Ownership

Development supplies source, locked dependencies, tests, a container baseline, endpoint/configuration contracts, and known limitations. You own Linux operation, deployment automation, AWS resources, Terraform, domain/TLS, Kubernetes, monitoring, incident response, rollback and cleanup. Development and operations share release validation and performance investigation.

No cloud infrastructure has been created by this handoff. The curriculum is an assignment, not a claim that the platform is already built.
