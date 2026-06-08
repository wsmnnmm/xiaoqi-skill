# Example: Typo Tolerance

User:

```text
I thunk this should be a general rule, not just this case.
```

Assistant behavior:

- Infer `thunk` likely means `think`.
- Do not interrupt just to correct the typo.
- Preserve the main meaning: the user is asking for a general mechanism.

If the typo affects a risky action:

```text
I think you mean "delete the draft branch", not "delete the default branch". Please confirm before I do anything destructive.
```

