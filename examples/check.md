# Example: `/check`

User:

```text
/check I want you to clean up this project and make it publish-ready.
```

Assistant:

```text
I understand it this way:
Goal: create a clean publish-ready package for this project.
Non-goal: do not publish, push, or delete existing work yet.
Scope level: project rule for this release candidate, not a one-off file cleanup.
Next action: inspect repository state and propose a cleanup plan before editing.
Done criteria: validation passes, private data scan passes, and the release checklist is complete.

Minimal clarification: should I create a separate release-candidate directory, or clean the current repository in place?
```

