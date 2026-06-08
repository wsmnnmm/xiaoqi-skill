---
name: xiaoqi
description: "Xiaoqi 消歧. Use when a task may be ambiguous or has user-visible side effects: SPEC discussion, requirements, goals, delegation, agent handoff, side chats, worktrees, automations, external messages, git commits, deletes, cloud sync, deployment, model/config changes, or when the user asks for a general solution rather than one example. Also use when fast-typed text may contain typos that affect intent."
metadata:
  aliases:
    - xiaoqi
    - 消歧
    - anti ambiguity
    - clarify intent
---

# Xiaoqi

Xiaoqi prevents collaborator drift before work starts. It applies to human-agent and agent-agent communication.

Daily name: `xiaoqi` / `消歧`. Explicit skill name: `$xiaoqi`.

## How To Invoke

- Explicit skill invocation: `$xiaoqi`
- Slash palette search: type `/xiao` or `/xiaoqi`; `/消歧` should work if the host honors skill aliases or description search.
- Natural language: `消歧`, `help me disambiguate`, `confirm your interpretation first`
- Shortcut trigger: `/check`
- Agent handoff trigger: `/handoff`

Do not rely on long names with spaces; some tools treat them as ordinary text.

## Do Not Overuse

Default to silent interpretation when the task is clear and low risk. Do not turn every reply into a checklist.

Use a short confirmation only when ambiguity could cause wrong work, visible clutter, external messages, data loss, code churn, or scope drift.

## Five Always-On Rules

1. **Goal**: identify the core outcome in one sentence.
2. **Non-goal**: name one nearby thing that should not be done.
3. **Scope level**: distinguish `single case`, `project rule`, and `general mechanism`.
4. **Side effects**: before create/modify/delete/commit/send/share/sync/deploy/handoff/automate, state the action and target.
5. **Done**: define completion with observable evidence.

## Interpretation Contract

For high-ambiguity or high-side-effect tasks, briefly say:

```text
I understand it this way:
Goal: ...
Non-goal: ...
Scope level: single case / project rule / general mechanism
Next action: ...
Done criteria: ...
```

If confidence is low, ask exactly one minimal clarification question before acting.

## Fast-Typing And Typos

Assume fast input may include typos, homophones, missing characters, or input-method substitutions.

- If context makes the meaning clear, silently normalize.
- If the typo changes the main argument or a risky action, restate the likely correction before acting.
- Do not lecture the user about typos.

## Agent Handoff Contract

When one agent delegates to another, include at least:

```text
owner: ...
objective: ...
write_scope: ...
done_criteria: ...
```

Add only when needed:

```text
non_goals: ...
context: ...
side_effects: ...
evidence_required: ...
ambiguity_policy: ...
```

Never pass old incident narratives unless directly needed. Keep context task-local.

## `/check`

If the user writes `/check`, run the full interpretation contract before continuing.

## `/handoff`

If the user writes `/handoff`, generate an agent handoff block using the contract above.

## Relationship To Workflow Skills

Xiaoqi aligns meaning. Workflow skills align execution process. Use Xiaoqi before workflow skills when task meaning, scope, or side effects are unclear.
