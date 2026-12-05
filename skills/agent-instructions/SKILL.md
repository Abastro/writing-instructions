---
name: agent-instructions
description: Use when writing or revising a CLAUDE.md, AGENTS.md, or similar instruction file for a coding agent, whether for a project or for personal use. Guides what belongs in the file, what to leave out, and how to keep it short enough to be followed.
---

# Instruction Files for Coding Agents

An instruction file such as `CLAUDE.md` is loaded into every session, before the agent knows the task. Every line costs attention in all of them, so the file should hold only what the agent needs each time and cannot learn from the code.

## Parameters

Before writing, determine these parameters. Take them from the request or from the repository. If either is still unclear, ask before you start.

- **Scope of the file**: Which sessions will load it, and who else maintains it.
    A project file (`./CLAUDE.md`) is shared with the team through version control. A personal file (`~/.claude/CLAUDE.md`) applies to every project its owner works on. A local file (`./CLAUDE.local.md`) holds one person’s settings for one project and stays out of version control.
- **Writing task**: What to write or revise, and where its facts come from: the repository, the owner’s stated preferences, or mistakes the agent has made before. For a revision, the default is to leave the file no longer than it was.

## Instructions

- Include only what the agent would get wrong without being told.
    For each line, ask whether the agent could find it by reading the code and whether removing it would cause a mistake. Leave out what the code shows, what a linter enforces, and advice that holds for any project.
- Give the exact commands.
    State how to build, run, lint, and test, including how to run a single test. Write each command in full, with the directory it runs from when that matters.
    Run each command before recording it. Mark any you could not run.
- Record what would surprise a newcomer.
    This may be files that are generated and must not be edited by hand, a setup step that fails silently when skipped, a directory whose name misleads, or a test that needs a service running.
- State the conventions that differ from the defaults.
    Say where the project departs from the usual practice of its language or framework. Leave the usual practice unstated.
- Mark the boundaries.
    Say what the agent must not touch, what needs the owner’s approval first, and when to ask instead of guessing.
    The file is advice the agent weighs; it enforces nothing. Where a rule must hold without exception, say that it needs a permission setting or a hook as well.
- Make each instruction concrete enough to check.
    Write “Run `make lint` before committing” in place of “keep the code clean.” Add the reason when it lets the agent judge a case the rule did not foresee.
    State each rule once, in plain words. Emphasis on every rule leaves none of them emphasized.
- Keep the file short, and move the rest to where it loads on demand.
    Aim well under two hundred lines. Put a multi-step procedure in a skill, and put guidance for one part of the codebase in an instruction file in that directory or in a path-scoped rule.
    Point to an existing document in place of copying it. An imported file still loads in every session, so importing organizes the file without making it cheaper.
- Put each instruction in the file whose scope matches it.
    A personal file holds what its owner wants in every project: how to communicate, which tools to prefer, what to ask before doing. Keep project facts out of it, and keep personal taste out of the shared project file.
    All the files that apply are loaded together, and none overrides another. Check that the new text does not contradict them.
- Describe the project as it is.
    Take each fact from the repository or from the owner. Where one is needed and you don’t have it, leave a marked placeholder.
    Leave out history, plans, and the state of current work; these go stale while the file keeps asserting them.
- Let the file grow from observed mistakes.
    Add a line when the agent repeats an error or the owner repeats a correction. Leave out guards against errors no one has seen.
    When revising, remove what the code has since made false or unnecessary.
- Check the file from the position of an agent starting a session with only this file and the repository.
    Can it build and test without guessing? Does it know what it must not do? Does any line conflict with another?
    Then reread for what to cut: would the agent make a mistake without this line?
