---
name: commit-message
description: Use when writing or revising a commit message, pull request description, or changelog entry. Guides what to state, in what order, and what to leave to the diff.
---

# Commit Messages and Change Descriptions

## Parameters

Before writing, determine these parameters. Take them from the request, the diff, or the repository's history. If the reason for the change is missing and the diff does not show it, ask before you start.

- **Intended reader**: The reviewer reading the change now and the maintainer tracing the history later. What do they know about the codebase, and what do they need to decide?
- **Change**: The diff, the reason for it, and the repository’s conventions for subject lines, prefixes, and trailers.

## Instructions

- State the change from the main point down to the details.
    Write a subject line that says what the commit does and stands alone in a one-line log. Follow the repository’s convention; without one, use the imperative mood and stay near fifty characters.
    In the body, give the reason for the change first, then the approach where the diff does not make it evident.
- Let the reader’s next question guide the body.
    Why was the change needed? Why this approach over the obvious one? What behavior differs afterward?
    If a simpler approach fails, say where; it saves the next person from trying it.
- Describe the change and leave out the work session.
    Cut the order in which you tried things, and cut what the diff already shows. Prefer the common word to a showier synonym (use, not utilize), and keep the technical terms the reader knows. Leave out praise for the change and intensifiers.
- Give each commit one purpose.
    If the subject line needs “and”, consider splitting the commit. Keep reformatting and renaming apart from changes in behavior.
- State each claim at the strength the evidence supports.
    Say what you tested and how. Say what you did not test.
    Reference only issues, commits, and discussions that exist. Where a reference is needed and you don’t have it, leave a marked placeholder.
- In a pull request description, write for the reviewer.
    Say what the change does and why, where to start reading, and how to verify it. Point out the part that most needs their judgment.
    Follow the repository’s template when it has one.
- Check the message from the reader’s position.
    Seeing only the subject line, can they tell whether the commit concerns them? Reading the body a year from now without the surrounding discussion, can they tell why the change was made?
    Then reread for what to cut: would the reader miss this sentence?
