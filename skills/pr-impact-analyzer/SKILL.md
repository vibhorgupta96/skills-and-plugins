---
name: pr-impact-analyzer
description: Map the blast radius of a pull request or local diff and identify the consumers, contracts, and validation it affects.
---

# PR impact analyzer

Confirm the target, base, and head. Use the PR's base or the user's named base;
for local branch changes compare against the merge base and include working-tree
edits only if requested. Record the revisions or describe any missing evidence.

Trace changed behavior from entry points through dependencies and callers.
Look for API, schema, event, configuration, permission, and deployment contracts.
Search for in-repo consumers and use available evidence for external ones.
Separate direct observations from inferred downstream effects.

Return a compact map: changed surface, affected consumers, compatibility
(backward-compatible, breaking, or unknown), and targeted verification. Name
likely gaps in migrations, rollout, rollback, or tests only where the diff
makes them relevant. Keep the analysis read-only.
