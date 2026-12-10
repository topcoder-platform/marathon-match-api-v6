# marathon-match-api-v6 — L1 troubleshooting guide

## Initial triage

1. Record the UTC onset, affected operation, observed status and scope of impact. Identify the last successful request or event without collecting its payload.
2. Compare desired and running ECS task counts, deployment events and the latest task probe for `/v6/marathon-match/health`. Determine whether the first failure coincided with a new task revision.
3. Correlate submission ID, phase, tester revision, ECS task state and score write. Inspect the scorer task's logs for a failed run even when the coordinator is healthy.

## Scoring job appears stuck

A slow scoring task can outlive its initiating HTTP request or event. Locate the run by submission identifier and check task status before requesting a second score.

If the affected state remains ambiguous, escalate to the service on-call with the revision, time window, correlation reference and dependency observations. Route suspected disclosure or incorrect authorization to Security through the restricted incident channel. Leave write retries, replay and rollback with the incident owner.

## Read-only ECS triage

With the production account and region selected, obtain the cluster and service from the linked target. This query returns rollout counts without fetching task environment values.

```bash
aws ecs describe-services --cluster "$ECS_CLUSTER" --services "$ECS_SERVICE" \
  --query 'services[].{desired:desiredCount,running:runningCount,pending:pendingCount,deployments:deployments[].[status,rolloutState,runningCount,desiredCount]}'
```

A healthy primary deployment with continuing business failures directs the investigation to the request or consumer path. Repeated task starts or a failed rollout directs it to the service events, stopped reason and application log stream.

## References and evidence

- [Production task probe](https://github.com/topcoder-platform/marathon-match-api-v6/blob/7c9a5b853ba18a2ce83185ca36d975a13d21fce6/deploy/prod-healthcheck.json)
- [src/api/kafka/marathon-match-submission.handler.ts](../src/api/kafka/marathon-match-submission.handler.ts) · [docs/submission-phase-scoring.md](../docs/submission-phase-scoring.md) · [docs/review-phase-scoring.md](../docs/review-phase-scoring.md)
- [Logging and monitoring](runbook-08-logging-monitoring.md)
- [Deployment and rollback](runbook-10-deployment-rollback.md)
- [Production target selection](https://github.com/topcoder-platform/marathon-match-api-v6/blob/7c9a5b853ba18a2ce83185ca36d975a13d21fce6/deploy/prod.json)
