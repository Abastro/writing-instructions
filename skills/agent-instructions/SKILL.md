---
name: agent-instructions
description: Use when writing, revising, or auditing a CLAUDE.md, AGENTS.md, or similar instruction file for a coding agent, for a project or for personal use. Covers what belongs in the file, what belongs in a skill, rule, or hook instead, and how to keep the file short.
---

# Instruction Files for Coding Agents

`CLAUDE.md` loads into every session, so each line takes some of the agent's attention on every task, relevant or not. Keep only lines that pass this test:

**Does this line change what the agent does, in a way it could not work out by reading the repository?**

## What goes in

- **How to confirm work.** The exact install, build, test, typecheck, and lint commands, and how to run a single test file. Give the command alone; "always run the tests" adds nothing to it.
- **Where the code misleads.** An old pattern that is everywhere but must not be copied, a directory that looks unused but is live, generated files that must not be edited by hand.
- **Decisions that are not in the repository.** Which helper the team settled on, how a deploy works, what needs review before it changes.
- **Corrections made twice.** If the owner has told the agent the same thing in two sessions, it belongs here.

## What stays out

- Architecture and file layout. The agent reads the repository.
- Usual practice for the language or framework, and anything a linter or formatter already enforces.
- General advice such as "write clean code," "be thorough," or "keep going until done."
- History, plans, and the state of current work. These go stale while the file keeps asserting them.
- Emphasis. `IMPORTANT` and capitals make the agent over-apply a rule. If a plainly worded line is being missed, the file is too long or the rule belongs in a hook.

## Where everything else belongs

| Content | Put it in |
| :- | :- |
| A rule for one part of the codebase | `.claude/rules/<topic>.md` with a `paths:` filter, or a `CLAUDE.md` in that subdirectory |
| A multi-step procedure (release, migration, incident) | A skill, which loads only when the task calls for it |
| A rule that must hold every time | A hook or a permission deny rule. The file is guidance the agent weighs and enforces nothing |
| One person's settings for this project | `CLAUDE.local.md`, kept out of version control |
| One person's preferences for every project | `~/.claude/CLAUDE.md` |

All the files that apply are loaded together, and none overrides another. A contradiction between them is resolved arbitrarily, so check the others before adding a line. An `@path` import still loads in every session; it organizes the file without making it cheaper.

When a line in the draft belongs elsewhere, say so and offer to move it. Do not leave it in the file.

## Shape of the file

Use short headers and one-line bullets. Write each line so that someone could check whether it was followed, and add the reason only when it helps with a case the rule did not foresee.

Say what to do. A line that only forbids names the unwanted behavior and leaves the agent to guess the wanted one, so pair every prohibition with the alternative: "Use the error helpers in `src/lib/errors.ts`" tells the agent more than "never throw raw strings."

```markdown
# Commands
- Install: pnpm install
- Run one test file: pnpm vitest run path/to/file.test.ts
- Typecheck: pnpm tsc --noEmit

# Conventions
- Throw errors through the helpers in src/lib/errors.ts
- src/legacy/ is still live; model new code on src/api/ instead of it

# Gotchas
- Integration tests need DATABASE_URL set, see .env.example
```

A project file this size is normal. Stay well under 200 lines.

A personal `~/.claude/CLAUDE.md` follows the same test, applied to the person: how they want the agent to communicate, which tools they prefer, what to ask before doing. Keep facts about any single project out of it.

## Writing a new file

1. Read the repository for the commands and for places where the code would mislead a newcomer. Run each command before recording it, and mark any you could not run.
2. Ask the owner for what the repository cannot show: team decisions, boundaries, and corrections they keep repeating. Do not invent these.
3. Draft, then cut. For each line, apply the test at the top. A generated first draft mostly needs lines removed.

## Revising an existing file

1. Remove lines that fail the test, name files or commands that no longer exist, or contradict another instruction file.
2. Replace vague lines with checkable ones: "Run `make lint` before committing" in place of "keep the code clean." Give each bare prohibition its alternative.
3. Move path-specific rules, procedures, and must-hold rules to the places in the table above.
4. Report what you removed and why, so the owner can restore a line you misjudged.
