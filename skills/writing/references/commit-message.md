# Commit Messages and Change Descriptions

## Parameters

- **Intended reader**: The reviewer reading the change now and the maintainer tracing the history later. What do they know about the codebase, and what do they need to decide?
- **Change**: The diff, the reason for it, and the repository’s conventions for subject lines, prefixes, and trailers. This takes the place of the writing task.

Take these from the request, the diff, or the repository’s history. Ask only when the reason for the change is missing and the diff does not show it.

## Instructions

- Write a subject line that says what the commit does and stands alone in a one-line log.
    Follow the repository’s convention; without one, use the imperative mood and stay near fifty characters.
    In the body, give the reason for the change first, then the approach where the diff does not make it evident.
- Answer in the body what the reader will ask.
    Why was the change needed? Why this approach over the obvious one? What behavior differs afterward?
    If a simpler approach fails, say where; it saves the next person from trying it.
- Describe the finished change, and write what the diff cannot show.
    The reader has the diff beside the message, and needs the result and its reason more than the path you took to it. Call things by the names the code and the project use.
- Give each commit one purpose.
    If the subject line needs “and”, consider splitting the commit. Put reformatting and renaming in their own commits, so a change in behavior stands out in its diff.
- Say what you tested and how. Say what you did not test.
    Reference only issues, commits, and discussions that exist.
- In a pull request description, write for the reviewer.
    Say what the change does and why, where to start reading, and how to verify it. Point out the part that most needs their judgment.
    Follow the repository’s template when it has one.
- When you check the message, read it without the surrounding discussion.
    Seeing only the subject line, can the reader tell whether the commit concerns them? Reading the body a year from now, can they tell why the change was made?
