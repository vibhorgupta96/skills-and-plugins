# Upstream sources

These are public sources. A **snapshot** is a checked-in copy of a particular
revision; an **adaptation** changes a snapshot locally; a **reference** is a
separate implementation or plugin you can inspect or install yourself.

| Local entry | Public source | Snapshot | Local treatment |
| --- | --- | --- | --- |
| handoff, grill-me, grilling, teach | [mattpocock/skills](https://github.com/mattpocock/skills), `skills/productivity/<name>` | `fe3b143d813e0d9f0b22531e4e4c5f239745d643` | Unmodified; [MIT notice](licenses/mattpocock-skills.txt) |
| mermaid-diagrams | [magnus919/agent-skills](https://github.com/magnus919/agent-skills/tree/main/mermaid-diagrams), `mermaid-diagrams` | `62effe6a354a41eb9352905dce21b592ac7e037d` | Adapted: validator renders with an installed Mermaid CLI and passes the filename as an argument; removed trailing whitespace in one reference example. [MIT notice](licenses/magnus919-agent-skills.txt) |
| create-codebase-docs | [jsifalda/ai-project-rules](https://github.com/jsifalda/ai-project-rules/blob/main/skills/create-codebase-docs/SKILL.md), `skills/create-codebase-docs` | `62dbc9167d7396edb2f79c9c930ecb9c2a706dbd` | Adapted: chat explanations stay read-only; README and agent instructions are opt-in. [Apache-2.0 license](licenses/jsifalda-ai-project-rules.txt) |
| pr-babysitter | [OpenAI Codex babysit-pr](https://github.com/openai/codex/tree/main/.codex/skills/babysit-pr) | — | Local read-only workflow; public counterpart can also retry CI and write changes. No upstream files copied. |
| api-contract-review | [oasdiff](https://github.com/oasdiff/oasdiff) | — | Local skill; optional public CLI for OpenAPI comparison. |
| goal-contract, pr-impact-analyzer | — | — | Local skills; no upstream dependency. |
| safe-to-publish, persona-feedback, decision-capture, tech-debt-triage | — | — | Original local skills; no upstream dependency. |
| learn-by-doing, own-your-changes | — | — | Original local learning skills; no upstream dependency. |

The Matt Pocock snapshots retain their upstream invocation metadata. The Mermaid
copy retains its standard `compatibility` field. Some host-specific validators
reject these fields; use the client’s own loader or point it at the skill directly.

## Optional plugins

| Catalog entry | Public source | Notes |
| --- | --- | --- |
| Cross-agent authoring tools | [Agent Skills Toolkit](https://github.com/product-on-purpose/agent-skills-toolkit) | Public alternative for authoring and validating Claude Code and Codex skills. |
| Compound Engineering | [EveryInc/compound-engineering-plugin](https://github.com/EveryInc/compound-engineering-plugin) | Full workflow bundle; install or refresh through the upstream instructions for your client. |
| Caveman | [JuliusBrussee/caveman](https://github.com/JuliusBrussee/caveman) | Use the optional writing skill first; review the separate proxy and its permissions before enabling it. |

## Refresh a snapshot on demand

Clone once into the ignored cache. For example, for Matt Pocock's four skills:

```sh
mkdir -p .upstream-cache
git clone https://github.com/mattpocock/skills.git .upstream-cache/mattpocock-skills
```

Later, refresh that reference and review the changes for the skill you want:

```sh
git -C .upstream-cache/mattpocock-skills pull --ff-only
git -C .upstream-cache/mattpocock-skills rev-parse HEAD
diff -ru skills/handoff .upstream-cache/mattpocock-skills/skills/productivity/handoff
```

A diff exit status of 1 means the copies differ. Review changes to instructions,
scripts, dependencies, and license notices before copying. Bring over the whole
skill folder, remove superseded files deliberately, and update the snapshot
revision and license if it changed. When refreshing only one entry from a shared
row, split that row so each skill still names its actual revision. Reapply the
scope limits for adapted skills and review the resulting diff. Fetching a new
revision never replaces your local copy automatically.
