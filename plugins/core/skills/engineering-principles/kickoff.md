# Kickoff

For a new app or service. Scripts and prototypes skip this file.

Settle what is expensive to change later, then prove the foundation with one thin feature before building the rest.

## 1. Decide

Interview the user about the topics below. Ask in small rounds, give a recommended answer with each question, and skip what does not apply. Look up facts yourself, and leave the decisions to the user.

When an answer makes the project noticeably bigger (another platform, a backend, accounts), say so before the next question: what it adds, and the smallest alternative that still solves the problem.

| Topic | Settle |
|---|---|
| **Product** | The problem, who has it, what v1 includes and what it leaves out |
| **Platforms** | Minimum OS versions and browsers, native or shared code |
| **Data** | Core entities, where they live, offline behaviour, migrations |
| **Identity** | Who signs in, how, and what each role may do |
| **Privacy** | Personal data held, why, for how long, how it is deleted, and which laws apply (GDPR in the EU) |
| **API** | Contract, versioning, and how old clients keep working |
| **Environments** | Development, staging, production, and where secrets live |
| **Observability** | Crash reporting, logs without personal data, the few metrics that matter |
| **Release** | How to ship, turn a feature off and roll back. On mobile, also how to force an update |

Done when every topic is decided, marked as not applicable, or listed as an open question with the point by which it must be answered. The user has confirmed the summary.

### Companion skills

Once the platforms are settled, compare the skills available in this session with this table. Tell the user in one message which relevant ones are missing and what each would add, then let them choose. The user installs them: in the Claude app through **Plugins → Add → Add marketplace**, or in the terminal with `/plugin marketplace add <marketplace>`. New skills need a new session or `/reload-plugins`.

| Project | Skills | Marketplace |
|---|---|---|
| Any | `tdd`, `diagnosing-bugs`, `code-review` | `mattpocock/skills` |
| Any | `writing-plans`, `executing-plans` | `obra/superpowers` |
| iOS / macOS | `swiftui-pro` | `twostraws/SwiftUI-Agent-Skill` |
| iOS / macOS | `swift-concurrency-pro` | `twostraws/swift-concurrency-agent-skill` |
| Android | the `android` plugin | `dbeleza/david-skills` |
| Web | the `web` plugin | `dbeleza/david-skills` |

Ask once. If the user declines or does not answer, carry on: these principles stand on their own.

## 2. Record

Write the answers into `docs/`, following [documentation.md](documentation.md): product scope and architecture in `architecture.md`, hard-to-reverse choices in `decisions/`, open questions in `status.md`. Create `status.md` now, before any code, and rewrite it at the end of every phase below. Write `CLAUDE.md` with what the app is, its commands and pointers to `docs/`.

## 3. Lay the foundation

- Project structure that follows the chosen architecture
- Linter, formatter and test setup with coverage measurement
- **CI on every pull request:** build, lint, tests, and a failure when coverage is below the target
- Environment configuration, with secrets outside the repository
- For apps with UI: design tokens, localisation and the component catalogue, following [ui.md](ui.md)

Put the CI steps in a script that also runs locally. Creating the remote repository needs its own yes from the user, as the Safety rules in [SKILL.md](SKILL.md) say. If they prefer to stay local, commit the CI file and run the script instead.

Done when the CI steps pass on a clean checkout, remotely or locally, and you have seen them fail on a broken test.

## 4. Walking skeleton

Build the smallest feature that crosses every layer, from the screen to the stored data, with its tests, and run it in a real environment. Fix the architecture now if it gets in the way, and update the docs to match.

Done when the feature works end to end and meets the Definition of done in [SKILL.md](SKILL.md). Show it to the user before building the next feature.
