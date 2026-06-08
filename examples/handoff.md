# Example: `/handoff`

User:

```text
/handoff ask a worker agent to review the README and examples.
```

Assistant:

```text
owner: docs-review-worker
objective: review README.md and examples/*.md for clarity, generic wording, and publish-readiness.
write_scope: read-only unless explicitly asked to patch docs.
done_criteria: return a report with issues grouped by blocker, should-fix, and optional polish.
```

Optional expanded form:

```text
non_goals: do not modify SKILL.md or publish anything.
context: this is a public skill repository candidate.
side_effects: no external messages, commits, or pushes.
evidence_required: cite file paths and exact lines or headings.
ambiguity_policy: ask one question if the review scope is unclear; otherwise proceed.
```

