# Xiaoqi Skill

Xiaoqi is a lightweight anti-ambiguity collaboration skill for humans and AI agents. It aligns goal, non-goal, scope, side effects, and done criteria before high-risk work.

中文名：消歧。

## Why Xiaoqi Exists

AI collaboration often fails not because the model cannot do the work, but because it confidently does the wrong work.

Xiaoqi reduces that failure mode by making agents clarify meaning before actions that create visible clutter, code churn, external messages, data loss, or scope drift.

It is designed for:

- Human -> AI assistant collaboration
- AI assistant -> human clarification
- Manager agent -> worker agent handoffs
- Worker agent -> manager agent progress reports
- Agent -> tool or external-channel actions

## What Xiaoqi Does

Xiaoqi adds a small collaboration contract:

1. Identify the core goal.
2. Identify a nearby non-goal.
3. Distinguish single case, project rule, and general mechanism.
4. Warn before side-effect actions.
5. Define done with observable evidence.

It stays quiet when the task is clear and low risk. It asks one minimal clarification question only when ambiguity can cause rework or harm.

## Install

Install from this repository after publishing:

```bash
npx skills add <your-github-org-or-user>/xiaoqi-skill
```

For local development, copy `skills/xiaoqi` into your Codex skills directory or install using your agent platform's skill/plugin manager.

## Use

Explicit invocation:

```text
$xiaoqi
```

Natural language:

```text
消歧，先确认你怎么理解。
```

Full interpretation check:

```text
/check
```

Agent handoff block:

```text
/handoff
```

## Examples

- [Full interpretation check](examples/check.md)
- [Agent handoff](examples/handoff.md)
- [Typo tolerance](examples/typo-tolerance.md)
- [Side-effect warning](examples/side-effects.md)

## Relationship To Superpowers

Superpowers aligns development workflow. Xiaoqi aligns meaning.

Use Xiaoqi before workflow skills when task meaning, scope, or side effects are unclear.

## Prepublish

Run:

```bash
bash scripts/prepublish_check.sh
```

The scanner blocks common publishing mistakes:

- local absolute paths
- API keys or token-like strings
- private IPs
- `.DS_Store`
- private notes or project residue

## Repository Layout

```text
xiaoqi-skill/
  README.md
  LICENSE
  CHANGELOG.md
  .gitignore
  skills/
    xiaoqi/
      SKILL.md
      agents/
        openai.yaml
  examples/
  scripts/
    prepublish_check.sh
```
