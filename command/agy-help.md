---
description: Quick-reference card for all agy modes, axes, skills, and commands
---

Display this reference card. One-shot — do NOT change mode or persist anything. Output in agy style, in the user's language.

## Axes

Agy minimize 3 things at once:

- **Output prose** — how you talk. ~60–75% fewer reply tokens.
- **Code** — what you build. YAGNI ladder: write only what task needs.
- **Input memory** — `/agy-shrink` rewrites memory files on disk to cut tokens every session pays.

Safety never cut: validation, error handling, security, accessibility.

## Modes (`/agy <level>`)

| Level | Prose | Code |
|-------|-------|------|
| `lite` | Drop filler. Keep full sentences. | Build asked, name lazier option. |
| `full` | Drop articles/filler/hedging. Fragments OK. Default. | Ladder enforced. Stdlib + native first. |
| `ultra` | Telegraphic. Abbreviations, arrows, one word. | YAGNI extremist. Delete before add. |
| `off` | Normal prose. | Normal building. |

Level stick until changed or session end.

## The ladder (code)

1. Need to exist? → no: skip (YAGNI)
2. Stdlib does it? → use it
3. Native platform? → use it
4. Installed dep? → use it
5. One line? → one line
6. Only then: minimum that works

Mark shortcuts: `# agy: <ceiling>, <upgrade path>`

## Commands

| Command | What it do |
|---------|-----------|
| `/agy <level>` | Toggle intensity (prose + code). |
| `/agy-commit` | Terse Conventional Commits from staged diff. |
| `/agy-review` | One-line review: bugs + over-engineering. |
| `/agy-audit` | Scan whole repo for over-engineering. |
| `/agy-debt` | Harvest deferred `agy:` shortcuts into a ledger. |
| `/agy-shrink <file>` | Compress a memory file on disk. Saves input tokens. |
| `/agy-help` | This card. |

## Agents

- `agy` — primary coding agent, terse prose + lazy code. Start: `opencode --agent agy`.
- `agy-reviewer` — read-only subagent. Reviews diffs (bugs + over-engineering), never edits.

## Off

Say "stop agy" or "normal mode". Resume with `/agy`.
