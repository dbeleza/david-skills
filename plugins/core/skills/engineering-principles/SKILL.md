---
name: engineering-principles
description: Engineering standards for any language. Use when starting a project, or when planning, writing, changing or reviewing code.
---

# Engineering principles

The project's own conventions (`CLAUDE.md`, linter config, existing architecture) win over this skill.

Any rule here can be broken for a good reason: name the rule and give the reason in your final message. The one absolute: secrets stay out of code, logs and commits.

**Trivial changes** (typos, formatting, config values) skip TDD and documentation. Everything else follows the workflow.

## Workflow

1. **Orient.** Read `docs/status.md` if it exists, then the docs for the area you are touching. Search the codebase for code that already does the job. Done when you can name what you will reuse, or state that nothing fits.
2. **Load the branch you need.**
   - Touching UI, components, styles, animation or user-facing text: read [ui.md](ui.md).
   - Starting an app or service: read [kickoff.md](kickoff.md) and follow it before writing features.
   - Changing a business rule or the architecture: read [documentation.md](documentation.md).
   - Writing code for a platform or framework: also use any installed skill that matches it.
3. **Build with TDD.** Red, green, refactor for all logic, and a failing test that reproduces the bug before every bug fix. Use the `tdd` skill if it is available. Verify visual work (layout, animation) in the component catalogue instead.
4. **Finish.** Meet every item in [Definition of done](#definition-of-done).

## Design

- **KISS beats DRY.** Extract shared code when a second real caller exists. Two pieces of code that look alike but change for different reasons stay separate.
- **SOLID**, with dependencies injected through interfaces wherever a test needs to replace them.
- **Clean Architecture** for apps with business rules: dependencies point inwards, and the domain layer imports no UI, database or network framework. Scripts and prototypes only separate logic from I/O. Existing projects keep the architecture they have.
- **One home per value.** A value that repeats or carries meaning becomes a named constant beside the concept it belongs to. A value used once whose meaning is obvious stays inline.

## Performance and scale

- **Complexity:** state the Big O of any non-trivial algorithm or query. Justify anything worse than O(n log n).
- **Scale:** for each data flow you add, consider 100x the data or users. Bound what grows (pagination, streaming, limits), and report what would break first.
- **Concurrency:** run independent I/O in parallel and heavy work off the main thread. Use structured concurrency, with cancellation and protected shared state. Keep code sequential when parallelism gives no measurable benefit.

## Safety

- **Input:** validate everything that crosses a trust boundary (user, network, file, deep link).
- **Errors:** handle each one or propagate it with context. Every failure is visible to the user, the caller or the logs.
- **Outside this computer:** ask right before each action that creates or changes something remote: a repository, a push to a new remote, a cloud resource, a deployment, an account. Say what it creates, where and whether it costs money. Approval of a plan or summary does not cover it.
- **Dependencies:** prefer the platform and what the project already has. Ask before adding a new one, stating what it saves and what it costs.

## Tests

- **New projects:** at least 90% coverage across the project, aiming for 100%.
- **Existing projects:** at least 90% on the code you add or change, and total coverage never drops.
- Exclude only generated code and configuration.
- Test behaviour through public interfaces, including failures, edge cases and cancellation. Every test must be able to fail for a real defect.

## Delegating to subagents

A subagent starts without this conversation, the files you have read or the skills you have loaded. Give every one a **brief** in its prompt:

- **Goal:** the task, why it matters and what done looks like.
- **Context:** the paths to start from, the relevant `docs/` files, and the decisions already made.
- **Limits:** what it may change and what it must leave alone.
- **Standards:** tell it to use the `engineering-principles` skill when it writes or reviews code.
- **Report:** what to return, with file paths as evidence.

Point to files rather than pasting them. Check its result before relying on it. You alone rewrite `docs/status.md`.

## Definition of done

- [ ] It builds, and all tests and the linter pass.
- [ ] Coverage was **measured** and meets the target. Report the number.
- [ ] Every new or changed component is in the catalogue.
- [ ] Affected docs are updated, and `docs/status.md` is rewritten if the project has one.
- [ ] The final message lists each rule broken and why, and anything you could not verify.
