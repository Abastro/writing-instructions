---
name: code
description: Use when writing, revising, or reviewing source code in any language. Guides structure, naming, comments, and scope of change for the reader who will maintain the code.
---

# Writing Code

## Parameters

Before writing, determine these parameters. Take them from the request, the project's instructions, or the surrounding code. If either is still unclear, ask before you start.

- **Intended reader**: Who will read and maintain the code, and how well they know the language, the codebase, and the problem domain.
- **Programming task**: What to write or change, the language and its constraints, and how far the change may reach. For a revision, the default scope is the smallest change that completes the task.

## Instructions

- Organize the code from the main idea down to the details.
    Let the top-level function read as the simplest account of what the program does, in the terms of the problem.
    Move each mechanism into a named piece whose purpose the reader can see before reading its body.
- Let the reader’s next question guide the order within a file.
    Keep a definition close to its first use, and keep together what changes together.
    If the obvious approach fails, say where it fails at the point where the reader would otherwise try it.
- Name things for what they mean to the reader.
    Name a value when the reader needs to track it. Write one-off expressions inline when clearer.
    Use one name for each concept and keep it throughout. Let the length of a name grow with the distance between its definition and its uses.
- Prefer the idioms of the language and preserve the conventions of the codebase.
    Match the existing formatting, error handling, and file layout. Look for an existing helper before writing a new one.
- Make every line do work.
    Cut unused code, checks for conditions that cannot occur, and generality that no caller needs. Introduce an abstraction when a second use shows its shape.
    Handle each error where something can be done about it, and make the message say what was expected and what was found.
- Comment what the code cannot say.
    This may be the reason for a choice, an invariant the code relies on, the source of a constant, or the simpler approach that does not work.
    Cut comments that restate the code or narrate the change; the history belongs in the commit message.
    On a public interface, document what the caller must supply, what they receive, and what can fail.
- Write each test as an example of the behavior it protects.
    Name the test after that behavior. Keep the input, the action, and the expected result visible together.
- Preserve the behavior you were not asked to change.
    This includes preconditions, edge cases, error behavior, and public interfaces. Leave unrelated code as it is, and report a problem you notice there without fixing it.
    Use only APIs you have confirmed exist. Where you need one you cannot confirm, leave a marked placeholder.
    Distinguish what you ran from what you expect to work, and flag any assumption about code you have not read.
- Check the code from the reader’s position as it unfolds.
    At each function, can the reader tell what it is for before reading its body? At each surprising line, can they find out why it is there?
    Then reread the diff for what to cut: would the reader miss this line?
