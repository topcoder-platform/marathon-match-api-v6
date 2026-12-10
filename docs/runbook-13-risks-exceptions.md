# marathon-match-api-v6 — Known risks and security exceptions

## Operational risk

A slow scoring task can outlive its initiating HTTP request or event. Locate the run by submission identifier and check task status before requesting a second score.

## Exception status

Formal acceptance requires the restricted Security exception register. No approval identifier, expiry or residual-risk sign-off for this scenario was established by this source review.

## Accountability

The service owner tracks mitigation and closure evidence. Security maintains any formal acceptance, affected environment and artifact, compensating control, review date and expiry. Confirm current status in that register for the audit period.

## References and evidence

- [src/api/kafka/marathon-match-submission.handler.ts](../src/api/kafka/marathon-match-submission.handler.ts) · [docs/submission-phase-scoring.md](../docs/submission-phase-scoring.md)
- [README.md](../README.md)
- [Vulnerability and patch management](runbook-12-vulnerability-patch-management.md)
