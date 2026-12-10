# marathon-match-api-v6 — Service flow

## Processing sequence

1. Resolve the submission and challenge, load the active tester and phase configuration and determine whether scoring applies.
2. Launch the scorer and correlate its task and runner history with the submission. Results feed the scoring and review paths after the initial event returns.

## Failure at the boundary

A slow scoring task can outlive its initiating HTTP request or event. Locate the run by submission identifier and check task status before requesting a second score.

Correlate submission ID, phase, tester revision, ECS task state and score write. Inspect the scorer task's logs for a failed run even when the coordinator is healthy.

## References and evidence

- [src/api/kafka/marathon-match-submission.handler.ts](../src/api/kafka/marathon-match-submission.handler.ts) · [docs/submission-phase-scoring.md](../docs/submission-phase-scoring.md) · [docs/review-phase-scoring.md](../docs/review-phase-scoring.md)
- [L1 troubleshooting guide](runbook-09-l1-troubleshooting.md)
