---
name: code
description: Use when writing, revising, or reviewing source code in any language. Guides structure, naming, comments, and scope of change, and how to weigh readability against correctness and performance.
---

# Writing Code

## Parameters

Code has two readers: the machine that executes it and the person who maintains it. Before writing, determine these parameters. Take them from the request, the project's instructions, or the surrounding code. If any is still unclear, ask before you start.

- **Intended reader**: Who will read and maintain the code, and how well they know the language, the codebase, and the problem domain.
- **Demands of the machine**: What the code must compute, on what platform, and within what limits of time, memory, or other resources. Which of these limits are measured requirements, and which paths are hot?
- **Programming task**: What to write or change, the language and its constraints, and how far the change may reach. For a revision, the default scope is the smallest change that completes the task.

## Instructions

- Satisfy the machine first, then write for the maintainer.
    Code that is wrong or misses a stated limit has failed, however well it reads. Among the versions that meet the demands, choose the one the intended reader can follow and change most easily.
- Trade readability for performance only where a measurement calls for it.
    Start from the clear version and measure it against the limit. Optimize the part the measurement points to and leave the rest plain.
    Choose the algorithm and data layout with care from the start, since these are costly to change later and a good choice rarely makes the code harder to read.
- Confine code that is hard to read behind an interface that is easy to read.
    Give the fast path the same contract as the clear one, so callers need not know which they use.
    Beside it, record what was measured, what the simpler version would be, and why it was not enough. Keep the simpler version as a test oracle when practical.
- Say it to the machine when the machine can check it.
    Prefer a type, an assertion, or a test over a comment that states the same constraint; the reader can trust what the compiler enforces and it cannot go stale.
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
    This may be the reason for a choice, an invariant the machine cannot check, the source of a constant, or the simpler approach that does not work.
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
    Where the code is harder to read than it could be, does a stated demand of the machine pay for it?
    Then reread the diff for what to cut: would the reader miss this line?
