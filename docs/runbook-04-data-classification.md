# marathon-match-api-v6 — Data flow and classification

## Personally identifiable information (PII)

**Scoring records.** Test submission runs can associate a member ID with a filename. Completion-notification records can hold a member handle and recipient email. Task or submission IDs can link a score and its execution history back to the competitor. [schema.prisma](../prisma/schema.prisma)

**Scoring artifacts.** Source archives, filenames and runner output may contain identifying text supplied by a competitor. Restrict original artifacts, individual scoring logs and delivery records to the authorized match context. [submission-phase-scoring.md](../docs/submission-phase-scoring.md) · [submission-runner-log-access.guard.ts](../src/shared/guards/submission-runner-log-access.guard.ts)

## Data in motion

Resolve the submission and challenge, load the active tester and phase configuration and determine whether scoring applies. Launch the scorer and correlate its task and runner history with the submission. Results feed the scoring and review paths after the initial event returns.

| Boundary | Data or operation | Handling |
| --- | --- | --- |
| Business data | Submission source, tester artifacts, private scores and runner logs | Restricted competition and evaluation material. |
| Scorer configuration and runner history | Tester, phase mapping and per-submission result metadata | Restrict tester artifacts and nonpublic runner logs to the appropriate competition context. |
| Isolated scorer and review results | Submission input, tester artifact and score | Carry the submission's access policy through scoring and result retrieval. |
| Diagnostic record | Time, operation, status and redacted correlation reference | Internal operational data. Restrict access to any identifier that can be joined back to a person. |
| Authentication boundary | Credentials, tokens and signed capabilities used by this workload | Restricted. Keep values out of URLs shared for support, exports and scan evidence. |

## Persistence and disclosure

Administrative configuration, copilot access and runner-log access use separate route policies. Broker consumers and scorer task launches use workload identities independently of browser roles.

Use the classifications above as engineering handling guidance. The data owner supplies the applicable retention period and deletion schedule for each production store and export.

## References and evidence

- [prisma/schema.prisma](../prisma/schema.prisma) · [src/api/kafka/marathon-match-submission.handler.ts](../src/api/kafka/marathon-match-submission.handler.ts) · [docs/submission-phase-scoring.md](../docs/submission-phase-scoring.md) · [docs/review-phase-scoring.md](../docs/review-phase-scoring.md)
- [Architecture diagram](runbook-02-architecture.md)
- [Backup, recovery and disaster recovery](runbook-11-backup-recovery-dr.md)
