---
name: tech-debt-triage
description: Rank technical debt across a codebase or module using observed maintenance friction, change frequency, and the work a fix would unlock.
---

# Tech debt triage

Start with the scope and the outcome the user wants to make easier, such as a
coming feature, safer releases, or faster tests. Inspect relevant code and
tests, recent changes, and incident or validation records when available. A
TODO, a large file, or an old dependency is a lead; show the cost it imposes
before recommending work. Check whether churn comes from real changes or
mechanical edits before using it as a priority signal.

For each candidate, record the evidence, who or what pays the recurring cost,
and what a fix would unlock. Weigh frequency, impact, timing, effort, and
migration risk. Prioritize debt that blocks near-term work or causes repeated
failures. Mark missing evidence and avoid made-up precision about savings.

Return a short ranked list with file or history references. For the top item,
name the smallest useful change and how to verify that it reduced the original
friction. Separate follow-up opportunities from work to defer, and explain any
close tradeoff. Keep triage read-only; do not edit code or open tickets unless
requested.
