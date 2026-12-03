# Mentored delivery lab

Target: interview evidence for January 2027 applications in Canada, UK, Australia and Europe. This is a learning plan, not a hiring guarantee. Progress by demonstrated ability, not dates.

## 0. Accept the developer handoff

Sign in to your second GitHub account and fork Alfred-Omosona/Beacon. Include all branches if GitHub offers that option. Alternatively, clone your fork, add the developer repository as upstream, fetch the handoff branch and start your working branch there:

```bash
git clone https://github.com/YOUR_SECOND_USERNAME/Beacon.git
cd Beacon
git remote add upstream https://github.com/Alfred-Omosona/Beacon.git
git fetch upstream codex/devops-handoff
git switch -c platform-lab upstream/codex/devops-handoff
git push -u origin platform-lab
```

Replace YOUR_SECOND_USERNAME. Open a PR into your fork's main branch. Keep the code lineage; never force-push over existing work. Check Actions is enabled in the fork. Use your own account/repository for pipeline identities and registry paths.

Create an issue per milestone. Explain who owns development, infrastructure and release approval. Read the contract before writing infrastructure.

## 1. Linux and networking

Use Ubuntu in WSL2 and keep the checkout under ~/projects. Install Linux Git, Node 22/npm, Docker, curl and jq from official instructions. Verify which node/npm you run; do not accidentally use Windows npm through WSL.

Learn pwd, ls, cd, mkdir, cp, mv, less, grep/rg, find, chmod, ps, kill, ss, curl, journalctl, systemctl and pipes. Explain users/permissions, processes, exit codes, environment variables, DNS, TCP, HTTP, TLS, CIDR and ports. Use Bash for repeatable scripts and Python for structured automation.

Run npm ci, npm test and npm start. From a second terminal curl -i http://localhost:3000/health and curl -s http://localhost:3000/api/info. Explain binding 0.0.0.0 versus localhost. Evidence: test output, listening port and endpoint responses.

## 2. Containers

Build the supplied Dockerfile. Explain every instruction before modifying it. Confirm image tests run, user is non-root, development dependencies are absent, logs are usable and SIGTERM exits cleanly. Test read-only mode and cap-drop ALL. Review base-image/dependency vulnerabilities and pin reviewed image digests. Record exceptions with reasons.

Deliberately break a test in a temporary local branch and prove docker build fails; restore it. Deploy two revisions and roll back to the first image. Explain image versus container, port mapping, layers, volumes and networks.

## 3. AWS budget and first deployment

Use MFA and a non-root identity for daily work. Verify account identity and region. Check credit restrictions and current estimates before creating resources. Create actual/forecast alerts at USD 25, 50, 75 and 90; they are notifications, not a spending cap.

Plan allocation (not a quote): USD 30 EC2/network/storage, USD 15 registry/logs/state/DNS, USD 15 short EKS experiment, USD 40 reserve. Domain registration may be extra. Start with EC2/Docker and avoid NAT gateways/load balancers in this first small lab.

Create one small compatible EC2 instance, security group and instance role. Prefer Systems Manager Session Manager; provide the agent, role and outbound HTTPS connectivity. If using SSH for a lesson, restrict port 22 to your IP and remove it afterwards. Never expose the Docker daemon or app port 3000 publicly. Run the app behind a reverse proxy.

Record provisioning and deployment commands before automating them. Verify restart after process/host failure. Stop or terminate compute when finished; volumes, addresses and other resources can still cost money.

## 4. Terraform

Recreate the understood EC2 architecture as code. Include providers/version constraints, lockfile, input validation, tags, outputs, IAM and network rules. Use fmt, validate, plan, review, apply. Do not manage an already existing resource twice: import it or build a separate replacement and remove the old lab intentionally.

Bootstrap a restricted encrypted versioned S3 state bucket separately. Use native S3 locking (use_lockfile=true) with a compatible Terraform version. Keep state, credentials and saved plans out of Git. Separate environments and access. Test drift detection, safe changes, re-creation and cleanup. Do not destroy the state backend before its managed infrastructure.

## 5. CI and supply-chain checks

Understand the existing GitHub Actions baseline. Add lint/static checks where useful, dependency/secret/container scans, image smoke tests and artifact records. Pin reviewed action commits. A red PR must not publish/deploy. Build an image once, tag by source SHA, record its digest and retain an SBOM.

For AWS delivery, add ECR as your registry and publish using GitHub OIDC. Restrict trust to the intended repository and branch/environment, check audience, and scope IAM permissions. Never give untrusted PR code cloud deployment credentials. Main builds publish; release jobs deploy the exact tested digest.

## 6. CD, DNS and HTTPS

Separate staging and production configuration. On a USD 100 lab budget these can run sequentially; document that this does not demonstrate isolated always-on environments. Promote the same image digest after staging checks. Configure production approval controls if supported by your repository plan; otherwise document a manual release gate.

Buy/use a domain only after confirming price. Point DNS to the stable public entry point. For the EC2 lab use a reverse proxy such as Caddy with ACME certificates, persistent certificate storage and required inbound ports. Verify HTTPS, HTTP redirect, certificate renewal and behavior after host restart/address changes.

Deploy through scoped automation such as SSM. Set timeouts, capture failures, verify the expected RELEASE_SHA and automatically stop/recover on failed smoke checks. Serialize deployments per environment. Save the prior digest/configuration and demonstrate rollback. The existing workflow is CI/image publication, not completed CD.

## 7. Monitoring and incidents

Start with structured logs, external HTTP checks and bounded CloudWatch logs/metrics. Learn Prometheus/Grafana locally before paying for always-on monitoring. Track request success/error rate, latency, CPU/memory/disk, restarts and certificate expiry. Define an SLI/SLO and what counts as a failed request.

Trigger an alert and record recovery. Drill stopped process, bad image, wrong port, DNS failure and blocked network rule in your own lab. Predict symptoms before breaking it. Write a blameless incident report with timestamps, evidence and prevention. Test rollback within five minutes.

## 8. Local Kubernetes

Use kind or minikube first. Create Namespace, Deployment and Service; configure probes, requests/limits, non-root security context, read-only root filesystem and dropped capabilities. Use ConfigMap for non-secret settings. Explain that base64 Kubernetes Secrets are not encryption.

Learn kubectl get, describe, logs, exec, rollout status/history/undo and events. Delete a pod and observe replacement; deploy a bad image and diagnose ImagePullBackOff; fix a broken readiness probe. Use port-forward first, then ingress. Scale to two replicas, distinguish pod recovery from node/high-availability guarantees. Add Helm only after understanding the manifests. HPA needs metrics; NetworkPolicy needs supporting networking.

## 9. Brief EKS exercise

Estimate the full cost before applying: cluster, nodes, volumes, IPv4, load balancer, NAT if used, logs and data. Use a standard-supported Kubernetes version. Plan a short session with a cleanup deadline, not a month-long cluster.

Provision through Terraform; configure EKS access entries and least-privilege RBAC. Decide restricted endpoint access and how the CI runner can reach it. Use workload identity for AWS access when needed; this app needs none. Understand node/ingress-controller permissions separately.

Deploy the same digest, test rollout/rollback, observe metrics and tear down. Remove Kubernetes load-balancer resources before deleting their controller/cluster, then inspect AWS for orphaned load balancers, volumes, IPs and logs. Explain a production alternative: multiple zones, replicated workloads, secure networking, managed data services, tested recovery and higher cost. Do not claim the single-node lab provides that resilience.

## 10. Portfolio and applications

Deliver an architecture diagram, clear README, short demo, CI links, Terraform plan examples, deployment/rollback evidence, cost record and incident report. State scope and limitations accurately.

Apply before everything is perfect. Compare a sample of live junior DevOps, cloud support, infrastructure and platform postings in Canada, UK, Australia and European countries. Record location, language, work eligibility/sponsorship, required skills and recurring gaps. Europe is not one hiring market.

Practise explaining DNS/TLS failure, IAM denial, failed rollout, state locking, immutable promotion, process-versus-container health and cost tradeoffs without reading notes. Learn Ansible fundamentals later when target roles need host configuration; it is not discontinued.

## Suggested pace

- Dec 3-9: Linux, handoff, Git and Docker.
- Dec 10-16: EC2 and Terraform.
- Dec 17-23: CI/CD, DNS/TLS, rollback.
- Dec 24-30: monitoring, incidents, local Kubernetes.
- Dec 31-Jan 6: short EKS lab if ready, portfolio and interview drills.

Dates are targets, not pass criteria. If fundamentals are weak, reduce scope rather than copy commands blindly. Begin targeted applications while learning.

## Official references

- https://docs.ansible.com/projects/ansible/latest/reference_appendices/release_and_maintenance.html
- https://aws.amazon.com/eks/pricing/
- https://developer.hashicorp.com/terraform/language/backend/s3
- https://docs.github.com/en/actions/how-tos/secure-your-work/security-harden-deployments/oidc-in-aws
- https://docs.aws.amazon.com/eks/latest/best-practices/security.html
- https://github.com/nodejs/Release
