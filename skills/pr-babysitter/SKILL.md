---
name: pr-babysitter
description: Monitor a named GitHub pull request for changes in required CI, actionable review threads, or mergeability.
---

# PR babysitter

Resolve the repository, PR number, base, and current head via an available
read-only GitHub connector or the authenticated GitHub CLI. If local
validation was requested, match the checkout to that head and run the
project's configured checks. Report local and remote results separately.

Take a baseline snapshot of PR state, required checks and workflow runs,
unresolved review threads, and mergeability. Query review threads with
resolution and outdated state when available; an unresolvable status is
unknown. Do not treat missing check or mergeability data as green.

Poll with bounded waits and respect rate limits. On a new head, discard the
old head's pass status and reevaluate. Report material changes only:
a required check failing or clearing, actionable review feedback, a new
blocker, or completion. Keep watching only within the current task.
Stop when the task's requested completion condition is met, the PR closes,
access fails, or progress needs user action. State the observed head and
remaining blockers. This workflow does not rerun CI, edit or push code, post
comments, resolve review threads, or merge.

Public counterpart: [OpenAI's babysit-pr](https://github.com/openai/codex/tree/main/.codex/skills/babysit-pr)
has additional mutation and repair behavior; this local skill intentionally
covers the read-only workflow.
