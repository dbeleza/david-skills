# david-skills

Skills for Claude: one set of engineering standards for any project, plus copies of selected Android and web skills that update weekly.

| Plugin | What it does |
|---|---|
| `core` | `engineering-principles`: standards for design, tests, docs, UI and starting a new app, in any language |
| `android` | Google's Android skills. There are more than 40, so turn the plugin off when you are not working on Android |
| `web` | Vercel's React best practices and web design guidelines |

## Install

**Claude app:** open **Plugins → Add → Add marketplace**, enter `dbeleza/david-skills`, then add the plugins you want.

**Claude Code in the terminal:**

```text
/plugin marketplace add dbeleza/david-skills
/plugin install core@david-skills
```

`core` works on its own. When you start a new app, it tells you once which companion skills are missing. It never installs anything itself.

## Recommended companions

`core` says what to demand from the code. These skills say how to do the work. All are optional.

| Skill | Use it for | Marketplace to add |
|---|---|---|
| [Matt Pocock's skills](https://github.com/mattpocock/skills) | TDD, debugging, code review, specs and tickets | `mattpocock/skills` |
| [Superpowers](https://github.com/obra/superpowers) | Exploring ideas, writing and executing plans | `obra/superpowers` |
| [SwiftUI Pro](https://github.com/twostraws/SwiftUI-Agent-Skill) | iOS and macOS: SwiftUI | `twostraws/SwiftUI-Agent-Skill` |
| [Swift Concurrency Pro](https://github.com/twostraws/swift-concurrency-agent-skill) | iOS and macOS: async code | `twostraws/swift-concurrency-agent-skill` |
| `android` (this repository) | Android | `dbeleza/david-skills` |
| `web` (this repository) | Web | `dbeleza/david-skills` |

Install only what your project needs, because every skill's description takes up context in each session. Read third-party skills before you trust them.

## Recommended setup

Claude can pick `engineering-principles` by itself. To make that more reliable, and to stop skills with similar jobs from competing, add this to `~/.claude/CLAUDE.md` (every project on your computer) or to a project's `CLAUDE.md` (also covers cloud sessions and teammates):

```markdown
Before planning, writing or reviewing code, use the `engineering-principles` skill.

## Which skill does what

If a skill named here is not installed, carry on without it.

- `engineering-principles` sets the project standards: coverage, docs, component catalogue, definition of done. Other skills decide how to do the work.
- New app or service: follow its `kickoff.md` instead of `superpowers:brainstorming`.
- TDD, debugging, code review and module design: use Matt Pocock's skills (`tdd`, `diagnosing-bugs`, `code-review`, `codebase-design`) instead of the Superpowers equivalents.
- Exploring a feature, writing plans and executing them: use the Superpowers skills, unless I started a Matt Pocock flow such as `/grill-with-docs` or `/to-spec`. Then stay in that flow.
- Also use the platform skills that match the code: `swiftui-pro` and `swift-concurrency-pro` for Swift, the `android` skills for Android, the `web` skills for web.
- Lasting facts go in `docs/`, as `documentation.md` describes. Once a plan is implemented, move what still matters there and delete the plan file.
```

## License

`plugins/core` is MIT licensed, see `plugins/core/LICENSE`. The copied skills keep their original licenses, listed below.

## Third-party skills in this repository

- `plugins/android`: copy of [android/skills](https://github.com/android/skills) (Apache 2.0, see `plugins/android/LICENSE.txt`). The skill folders were reorganised into `skills/<name>`.
- `plugins/web`: copy of two skills from [vercel-labs/agent-skills](https://github.com/vercel-labs/agent-skills) (MIT, according to its README), by Vercel.

A GitHub Action refreshes both every Monday. Do not edit them here, because the next sync overwrites the changes.

This repository is not official and is not affiliated with Google, Vercel or the authors of the recommended skills.
