# marathon-match-api-v6 — Service overview

Coordinates marathon tester configuration, compilation and asynchronous scoring. The API service and the ECS scoring tasks have separate lifecycles.

CircleCI promotes an image digest to ECS. The production manifest identifies the service, task family and container-to-image mapping.

Reviewed against [`develop@1e59600a`](https://github.com/topcoder-platform/marathon-match-api-v6/tree/1e59600ad2c688e72632dbf344ce24030e06707d) and [`master@7c9a5b85`](https://github.com/topcoder-platform/marathon-match-api-v6/tree/7c9a5b853ba18a2ce83185ca36d975a13d21fce6) on 10 December 2026. The release job identifies the artifact deployed for a particular run.

## Runbook

- [Architecture diagram](runbook-02-architecture.md)
- [Service flow](runbook-03-service-flow.md)
- [Data flow and classification](runbook-04-data-classification.md)
- [API and Swagger reference](runbook-05-api-reference.md)
- [Authentication and authorization](runbook-06-authentication-authorization.md)
- [Secrets and certificate management](runbook-07-secrets-certificates.md)
- [Logging and monitoring](runbook-08-logging-monitoring.md)
- [L1 troubleshooting guide](runbook-09-l1-troubleshooting.md)
- [Deployment and rollback](runbook-10-deployment-rollback.md)
- [Backup, recovery and disaster recovery](runbook-11-backup-recovery-dr.md)
- [Vulnerability and patch management](runbook-12-vulnerability-patch-management.md)
- [Known risks and security exceptions](runbook-13-risks-exceptions.md)

## References and evidence

- [README.md](../README.md) · [.nvmrc](../.nvmrc)
- [Production workflow](https://github.com/topcoder-platform/marathon-match-api-v6/blob/7c9a5b853ba18a2ce83185ca36d975a13d21fce6/.circleci/config.yml) · [Production target selection](https://github.com/topcoder-platform/marathon-match-api-v6/blob/7c9a5b853ba18a2ce83185ca36d975a13d21fce6/deploy/prod.json) · [Production deployment job](https://app.circleci.com/workflow/278db157-acda-4897-b322-6e4f0715d46d/job/8c6ca913-a2ec-4eb7-8f4f-6afdb01a3d1a) · [Merged production PR](https://github.com/topcoder-platform/marathon-match-api-v6/pull/484)
