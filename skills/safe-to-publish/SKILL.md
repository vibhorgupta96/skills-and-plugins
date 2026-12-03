---
name: safe-to-publish
description: Audit what a proposed Git push, pull request, or repository visibility change would expose before publication.
---

# Safe to publish

Identify the destination, its visibility, and the exact refs or files that will
be shared. Check live destination state when access permits; local tracking
refs alone do not prove it. If the destination or payload is uncertain, state
what you could verify and what still blocks a publication decision.

- For an initial push, inspect the outgoing refs and their reachable history.
- For a push to an existing repository, inspect commits and blobs newly reachable
  from the outgoing refs. Also review the proposed PR text and diff if applicable.
- For a visibility change, inspect all published branches, tags, and reachable
  history. Check release assets, attachments, and other public-facing surfaces
  when present; report those you cannot inspect.

Distinguish staged, unstaged, ignored, and untracked files. Inspect file contents,
historical versions, and commit metadata for secrets, private links, employer or
customer data, personal contact details, accidental artifacts, and third-party
content without clear reuse terms. Use configured local scanners when available;
do not upload private material to a scanning service. Never echo suspected secret
values. Cite the path, ref or commit, and kind of exposure instead.

Report scope, blockers, and unchecked areas. Say “no blockers found in the
inspected scope” only when the evidence supports it. The audit is read-only:
it does not stage, publish, change visibility, or rewrite history.
