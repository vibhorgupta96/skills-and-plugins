---
name: goal-contract
description: Define a verifiable outcome, operating limits, and stop conditions before a long autonomous task.
---

# Goal contract

Inspect the current state and existing validation before proposing the contract.
Use this for work spanning multiple checkpoints or with ambiguous completion.
Resolve consequential ambiguities with the user; infer routine details and label
assumptions.

Record the desired outcome, permitted targets and actions, out-of-scope changes,
and any user-set budget. For each acceptance criterion, name an observable check
and the result that counts as a pass. Prefer an external observation for external
outcomes; a local configuration change cannot prove delivery or deployment.

Name the stopping conditions: acceptance checks passed, a hard limit reached, or
progress requires user input, access, or a new authorization. Record how to resume
from evidence. A contract describes authorization already granted; it never
grants new permissions or starts an autonomous run by itself.
