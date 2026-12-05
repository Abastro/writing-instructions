---
name: code
description: Use when writing, revising, or reviewing source code in any language. Guides design, naming, comments, tests, and scope of change so that the code works now and can be changed reliably later.
---

# Writing Code

Code has two readers. The machine executes the present version; the maintainer reads it in order to write the next one. Meet the machine’s demands, and among the versions that do, choose the one that keeps the next change cheap and safe.

## Parameters

Before writing, determine these parameters. Take them from the request, the project's instructions, or the surrounding code. If any is still unclear, ask before you start.

- **Intended reader**: Who will read and maintain the code, and how well they know the language, the codebase, and the problem domain.
- **Demands of the machine**: What the code must compute, on what platform, and within what limits of time, memory, or other resources. Which of these limits are measured requirements, and which paths are hot?
- **Expected lifetime**: How long the code will live and how often it will change. A one-off script or experiment owes little to the next change; a library others depend on owes a great deal. Apply the instructions below in proportion.
- **Programming task**: What to write or change, the language and its constraints, and how far the change may reach. For a revision, the default scope is the smallest change that completes the task.

## Instructions

### Satisfy the machine

- Make the code correct first, then clear, then fast.
    Code that is wrong or misses a stated limit has failed, however well it reads.
- Trade ease of change for performance only where a measurement calls for it.
    Start from the clear version and measure it against the limit. Optimize the part the measurement points to and leave the rest plain.
- Confine code that is hard to read behind an interface that is easy to read.
    Give the fast path the same contract as the clear one, so callers need not know which they use.
    Beside it, record what was measured, what the simpler version would be, and why it was not enough. Keep the simpler version as a test oracle when practical.

### Let the reader understand a part without reading the whole

- Choose the data representation first.
    With the right data structures, the code that uses them is nearly obvious. Prefer a representation in which invalid states cannot be expressed.
    Take the same care with the algorithm and data layout; these are costly to change later, and a good choice rarely makes the code harder to read.
- Organize the code from the main idea down to the details.
    Let the top-level function read as the simplest account of what the program does, in the terms of the problem.
    Keep a definition close to its first use, and keep together what changes together.
- Name things for what they mean to the reader.
    Name a value when the reader needs to track it. Write one-off expressions inline when clearer.
    Use one name for each concept and keep it throughout. Let the length of a name grow with the distance between its definition and its uses.
- Prefer the idioms of the language and preserve the conventions of the codebase.
    Match the existing formatting, error handling, and file layout. Look for an existing helper before writing a new one.
- Make every line do work.
    Cut unused code, checks for conditions that cannot occur, and generality that no caller needs. Introduce an abstraction when a second use shows its shape.
- Comment what the code cannot say.
    This may be the reason for a choice, an invariant the machine cannot check, the source of a constant, or the simpler approach that does not work.
    Cut comments that restate the code or narrate the change; the history belongs in the commit message.

### Limit what a change can affect

- Hide each decision that may change behind a small interface.
    A module should offer much and ask little of its callers. Keep a decision about format, storage, or policy in one place, so that changing it changes one module.
    On a public interface, document what the caller must supply, what they receive, and what can fail.
- Keep state and effects few and visible.
    Separate computing a result from acting on the world. Limit what can be mutated and by whom, and pass data explicitly where a shared variable would hide the dependency.
- Check at the boundary and trust inside.
    Validate input where it enters the system and fail early, with a message that says what was expected and what was found.
    Handle each error where something can be done about it.
- Preserve the behavior you were not asked to change.
    This includes preconditions, edge cases, error behavior, and public interfaces. Leave unrelated code as it is, and report a problem you notice there without fixing it.

### Find mistakes early

- Understand before changing.
    Read the code the change touches and the code that calls it. When fixing a bug, reproduce the failure and confirm its cause before writing the fix.
- Say it to the machine when the machine can check it.
    Prefer a type, an assertion, or a test over a comment that states the same constraint; the reader can trust what the compiler enforces, and it cannot go stale.
- Write each test as an example of the behavior it protects.
    Name the test after that behavior. Keep the input, the action, and the expected result visible together.
    Test through the interface, so the test survives a change of implementation.
- Work in small verified steps.
    Keep the program working after each step, so that a failure points to the last one.
    Use only APIs you have confirmed exist. Where you need one you cannot confirm, leave a marked placeholder.
    Distinguish what you ran from what you expect to work, and flag any assumption about code you have not read.
- Check the code from the position of the person making the next change.
    Can they tell what each function is for before reading its body? Can they predict what a change here would affect? If they get it wrong, what will tell them?
    Where the code is harder to read than it could be, does a stated demand of the machine pay for it?
    Then reread the diff for what to cut: would the reader miss this line?
