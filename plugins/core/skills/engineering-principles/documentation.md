# Documentation

`docs/` is the project's **second brain**: whatever a fresh session needs and cannot learn from the code. It lives in the repository, so it changes in the same commit as the code it describes.

## Structure

```text
CLAUDE.md               short: what the app is, commands, conventions, pointers to docs/
docs/
├── architecture.md     product scope, layers, modules, data flow, and why
├── business-rules/     one file per domain, e.g. subscriptions.md
├── decisions/          one short file per hard-to-reverse decision
├── glossary.md         business terms, as used in the code
└── status.md           current state of the work
```

If the project already documents these elsewhere, use its structure. Create each file when it has its first real content.

## One home per fact

Each fact lives in one file, and other files link to it. Before creating a file, look for the one that already covers the topic and edit it. Remove what your change made untrue.

Leave out what the code already shows. Write down rules, reasons and constraints.

## When to update

| File | Update when |
|---|---|
| `status.md` | The project starts, a milestone is reached, or a non-trivial task ends |
| `business-rules/` | A rule is added, changed or removed |
| `architecture.md` | The scope, a layer, a module or a data flow changes |
| `decisions/` | A choice would be costly to reverse |
| `glossary.md` | A business term appears or changes meaning |

## status.md

Saves the work before the context is compacted or the session ends. **Rewrite** it each time, within about 40 lines. Compaction can come without warning, so in a long task the milestones matter more than the end.

```markdown
# Status
Updated: YYYY-MM-DD

## In progress
## Next step
## Open problems and questions
## Verified facts worth keeping
```

Record only what you checked in the code, in a test or with the user. Mark anything else as **unverified**. After a compaction, reread this file and trust it and the code over your memory of the conversation.

## Business rules

```markdown
# Subscriptions

## A cancelled plan stays active until the period ends
- **Why:** the customer has already paid for it.
- **Applies to:** monthly and annual plans, not trials.
- **Code:** `SubscriptionPolicy`
```

## Decisions

Name the file `NNNN-short-title.md`. Give the context, the decision, the alternatives rejected and the consequences, in a few lines each. When a decision is replaced, mark the old one as superseded and link to the new one.
