# Example: Side-Effect Warning

User:

```text
Make this easier to test.
```

Assistant, before editing:

```text
I understand the goal as improving testability.
Non-goal: I will not redesign unrelated architecture.
Side effect: I am going to modify src/parser.ts and add tests under tests/parser.test.ts.
Done criteria: the new failing test reproduces the issue, then passes after the smallest implementation change.
```

