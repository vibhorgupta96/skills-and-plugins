---
name: own-your-changes
description: Quiz the user on a selected code change, especially AI-assisted work, to check whether they understand its behavior, tradeoffs, and failure modes.
---

# Own your changes

Establish the change from a supplied diff, a named commit or pull request, or
an agreed working-tree scope. Read enough surrounding code and existing tests
to check expected behavior. If the evidence is incomplete, skip questions whose
answers would require guessing. No session export or transcript is needed.

Ask one question at a time and wait for the user's reasoning before revealing
an answer. Start with the purpose of the change, then test one or more specific
judgment calls: trace a representative input, explain a tradeoff, predict a
failure, or name a test that would catch a regression. Prefer questions about
observable behavior over recalling file names or implementation trivia.

Compare each answer with the diff and relevant tests. Say what was correct,
point out any consequential gap with a file reference, and ask a narrow
follow-up if needed. Accept alternate explanations when the evidence supports
them. At the end, summarize what the user explained confidently and one thing
to verify or practice next.

Keep the quiz read-only and in chat. Do not alter the change, post review
comments, or create a progress record unless requested.
