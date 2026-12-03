# Skills and plugins

A personal collection of reusable workflows for Codex, Claude Code, and other
agents that support skill folders. Nothing in the collection is installed or
activated automatically.

| Tool | Use it for | Where it lives |
| --- | --- | --- |
| Session handoff | Resume work in a fresh session or another agent | [handoff](skills/handoff/SKILL.md) |
| Grill me | Stress-test a plan or decision before acting | [grill-me](skills/grill-me/SKILL.md) and [grilling](skills/grilling/SKILL.md) |
| Goal contract | Define success, evidence, and stopping conditions for long tasks | [goal-contract](skills/goal-contract/SKILL.md) |
| PR impact analyzer | Find affected consumers, contracts, and tests | [pr-impact-analyzer](skills/pr-impact-analyzer/SKILL.md) |
| PR babysitter | Monitor CI and review feedback without writing to GitHub | [pr-babysitter](skills/pr-babysitter/SKILL.md) |
| Teach | Learn a topic across sessions; writes to a dedicated learning workspace | [teach](skills/teach/SKILL.md) |
| Learn by doing | Work through a real task with hints, predictions, and feedback | [learn-by-doing](skills/learn-by-doing/SKILL.md) |
| Own your changes | Check your understanding of a selected diff after the work is done | [own-your-changes](skills/own-your-changes/SKILL.md) |
| Codebase guide | Explain architecture and write an onboarding guide if requested | [create-codebase-docs](skills/create-codebase-docs/SKILL.md) |
| UML diagrammer | Author and validate Mermaid architecture and workflow diagrams | [mermaid-diagrams](skills/mermaid-diagrams/SKILL.md) |
| API contract review | Detect changes that could break existing clients | [api-contract-review](skills/api-contract-review/SKILL.md) |
| Safe to publish | Check what a proposed Git publication would expose | [safe-to-publish](skills/safe-to-publish/SKILL.md) |
| Persona feedback | Review a draft from selected audience perspectives | [persona-feedback](skills/persona-feedback/SKILL.md) |
| Decision capture | Record an agreed decision, its tradeoffs, and when to revisit it | [decision-capture](skills/decision-capture/SKILL.md) |
| Tech debt triage | Rank cleanup by recurring friction and the work it would unlock | [tech-debt-triage](skills/tech-debt-triage/SKILL.md) |
| Cross-agent authoring tools | Author and validate skills across agent hosts | [Agent Skills Toolkit](UPSTREAMS.md#optional-plugins) |
| Compound Engineering | Try an integrated engineering workflow | [Upstream plugin](UPSTREAMS.md#optional-plugins) |
| Caveman | Try a terse writing mode | [Upstream plugin](UPSTREAMS.md#optional-plugins) |

Use a local skill by pointing your agent to its `SKILL.md`, or copy the whole
folder into a skills directory supported by your client. Keep the supporting
files together. Install both `grill-me` and `grilling` on clients that support
the delegated Skill call; otherwise point the agent directly at `grilling`.
Include the relevant notice from [licenses/](licenses/) when redistributing a
copied skill.

[UPSTREAMS.md](UPSTREAMS.md) records public repositories, snapshot revisions,
license notices, local adaptations, and the manual update procedure. Plugin
references do not install anything, and refreshing a source checkout does not
change live agent configuration.
