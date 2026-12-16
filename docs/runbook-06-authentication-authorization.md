# marathon-match-api-v6 — Authentication and authorization

## Trust decision

Administrative configuration, copilot access and runner-log access use separate route policies. Broker consumers and scorer task launches use workload identities independently of browser roles.

## Verification

For an authorized sample, compare the source principal, allowed operation and destination identity. Verify that stored event state and downstream credentials belong to the intended environment. Retain the policy revision and outcome. Omit credentials, raw claims and personal identifiers from audit evidence.

## References and evidence

- [src/shared/guards/challenge-copilot-resource.guard.ts](../src/shared/guards/challenge-copilot-resource.guard.ts) · [src/shared/guards/submission-runner-log-access.guard.ts](../src/shared/guards/submission-runner-log-access.guard.ts)
- [src/shared/guards/challenge-copilot-resource.guard.spec.ts](../src/shared/guards/challenge-copilot-resource.guard.spec.ts) · [src/shared/guards/submission-runner-log-access.guard.spec.ts](../src/shared/guards/submission-runner-log-access.guard.spec.ts)
- [Data flow and classification](runbook-04-data-classification.md)
