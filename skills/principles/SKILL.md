---
name: principles
description: Use when writing or revising a statement of a project's goal and principles, such as a PRINCIPLES.md, a charter, or the goal and principles part of a guide or README. Guides how to state the goal, derive each principle from it, name the principles so they can be cited, and keep methods and status off the page.
---

# Goals and Principles

A principles page states what a project is for and the judgments that follow from that. People and agents read it before they change the project and cite it when they decide, so it has to be readable in one pass and easy to recall.

It works in three layers. The **goal** says what the work is for. A **principle** is a judgment that follows from the goal and holds however the work is done. A **method** is a concrete way to serve a principle, and it is replaced when it fails. The page holds the first two.

## Parameters

Before writing, determine these parameters. Take them from the request, the project's instructions, or the project's files. The goal and what must be kept are the owner's to decide: when they are not stated, use the `interview` skill to ask, and have the owner confirm any wording you propose.

- **Intended reader**: Who will read the page before working on the project, whether people or agents, and what they already know about it.
- **Goal**: What the project is for, and whether it is a condition to meet or a direction to keep moving in.
- **What must be kept**: What no gain toward the goal may cost, when the goal alone would allow a bad trade.
- **Writing task**: What to write or revise, and the kind of page: a principles page for a project, or a guide that carries its own goal and principles. For a revision, the default is to keep each principle's name, because other text cites it.

## Instructions

- State the goal in one sentence that the reader can decide.
    A goal is a condition to meet or a direction to move in. A direction suits a project that is finished and maintained to get better.
    For a condition, the reader can tell of a given result whether it meets the goal. For a direction, the reader can tell which of two results goes further. The judgment may be a person's and need not be a machine check.
    Define each term of the goal directly under it. Say what the goal does not promise where the reader would otherwise assume it.
- Say what must be kept when the goal alone would allow a bad trade.
    Beside the goal, name in a sentence what no gain toward it may cost, such as correctness under a goal of speed, or security in a cryptographic library.
    A direction needs this most, because "as much as possible" alone justifies any trade. Leave it out when the goal's own terms already rule the trade out.
- Derive each principle from the goal.
    After each principle, give one sentence that says how it contributes to the goal or protects what must be kept.
    Ask which part of the goal would fail if the principle were dropped, and remove a principle for which there is none. Put a longer argument on a separate rationale page and link it.
- Keep as principles only what holds however the work is done.
    Ask whether the statement would still hold if the tools or the approach changed. A statement that would not is a method.
    On a project's principles page, move each method to the page for the work it belongs to. In a guide, methods may follow the principle they serve, as unnamed bullets, so that the guide stays self-contained.
    A project may call its principles rules or conditions. Treat them as principles when they pass this test.
- Keep the page to what stays true while the work changes.
    Move the current state and open work to a status page, plans to a roadmap, and history to the changelog or the commit log. Tell the owner what you moved and where.
- Name each principle, and cite it by that name.
    Open each principle with a short name or a lead sentence in bold that says what it asks. A reader who meets the name elsewhere can recall the principle from it, and adding or removing a principle leaves every other citation correct.
    Choose a name the page does not also use as an ordinary word. When a lead sentence is cited and is too long to quote, shorten it to a name.
    Write the principles as an unnumbered list, and state how many there are in the sentence that introduces them, so the reader can see that none is missing. Keep numbers for steps that run in order.
- Fit the goal and the principles in one pass.
    Aim for about one screen. When the page grows past that, look for principles that overlap, methods among the principles, and reasons that run beyond a sentence.
- Check the page from the reader's position.
    After one reading, can they state the goal and recall each principle by its name? Given a result, can they decide whether it serves the goal, and whether it kept what the page says must be kept?
    Given a choice the page does not mention, do the principles settle it?
    Then reread for what to cut: would the reader miss this sentence?
