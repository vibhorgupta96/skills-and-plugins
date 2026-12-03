---
name: api-contract-review
description: Compare API contract revisions for breaking changes and assess their effect on existing clients.
---

# API contract review

Identify the protocol, contract artifacts, deployed baseline, proposed
revision, and consumer guarantees. Compare the same interface and version
across both revisions. For OpenAPI, prefer the project's existing comparator
or an installed [oasdiff](https://github.com/oasdiff/oasdiff) CLI. Keep private
specs local. If no comparator is available, inspect locally and state the
limits.

Check endpoint and method removal, stricter input validation, response shape
or status changes, type and enum compatibility, authentication and permission
changes, and defaults or behavioral changes the schema may miss. Evaluate
request and response compatibility from the client's perspective. Verify
representative flags against the actual contract and implementation.

Report each actionable change with a contract location, affected consumer,
compatibility impact, and the smallest useful test or migration. Separate
confirmed breaks from unknown consumer impact and tooling limitations.
