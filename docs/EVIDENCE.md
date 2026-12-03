# Engineer evidence template

Copy this per ticket. Never paste credentials or Terraform state.

- Ticket and goal:
- Date and environment:
- Source SHA / image digest:
- Hypothesis before running a command:
- Commands and sanitized output:
- Expected vs actual result:
- Explanation of why it works:
- Failure observed and diagnosis:
- Change and verification:
- Rollback result and elapsed time:
- AWS resources/cost estimate and cleanup verification:
- Remaining limitations:

## Incident report

- User-visible impact and detection:
- Timeline in UTC:
- Evidence and root cause:
- Recovery action and duration:
- Why existing checks missed it:
- Prevention action, owner and verification:

## Release record

- Change/PR:
- Test and vulnerability-review evidence:
- Previous and new immutable image digests:
- Infrastructure plan review:
- Staging smoke/load-test results:
- Approval and deployment time:
- Production smoke tests / expected release comparison:
- Rollback trigger and procedure:

## Review standard

Pass when you can reproduce, explain, deliberately break, diagnose, repair and clean up the work. Screenshots alone are insufficient. Do not claim planned Terraform, Kubernetes, database or production experience as completed work.
