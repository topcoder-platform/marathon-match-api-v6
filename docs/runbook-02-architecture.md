# marathon-match-api-v6 — Architecture diagram

Coordinates marathon tester configuration, compilation and asynchronous scoring. The API service and the ECS scoring tasks have separate lifecycles.

```mermaid
flowchart LR
    inputNode["Kafka submission events"] -.->|"consume"| serviceNode["marathon-match-api-v6 on ECS"]
    operator["Authorized scorer administrator"] -->|"Configure tester and phases"| serviceNode
    serviceNode -->|"load tester and task history"| dep0["PostgreSQL"]
    serviceNode -->|"launch scoring attempt"| dep1["ECS scoring tasks"]
    serviceNode -->|"record scoring outcome"| dep2["Review API"]
```

CircleCI promotes an image digest to ECS. The production manifest identifies the service, task family and container-to-image mapping.

## References and evidence

- [src/api/kafka/marathon-match-submission.handler.ts](../src/api/kafka/marathon-match-submission.handler.ts) · [docs/submission-phase-scoring.md](../docs/submission-phase-scoring.md) · [docs/review-phase-scoring.md](../docs/review-phase-scoring.md)
- [Production target selection](https://github.com/topcoder-platform/marathon-match-api-v6/blob/7c9a5b853ba18a2ce83185ca36d975a13d21fce6/deploy/prod.json)
- [Restricted infrastructure evidence](https://github.com/topcoder-platform/v6-services-iac/blob/dee28e8a34b08f5c049c863f49560f96f01b7ae7/services/marathon-match-api-v6/deploy/prod-baseline.json)
