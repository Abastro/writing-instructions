---
name: design-doc
description: Use when writing or revising a design document, proposal, RFC, or architecture note for software not yet built or a change not yet made. Guides how to state the problem, compare alternatives, and argue a recommendation for the people who will decide.
---

# Design Documents

A design document argues for a decision before the code exists. Once the decision is made and built, its description belongs in the documentation; use `code-docs` for that.

## Parameters

Before drafting, determine these parameters. Take them from the request or from the project's instructions. If any is missing, ask before you start. When the request is brief and the document must fit the author's preferences, use the `interview` skill to ask.

- **Intended reader**: Who will decide or review, what they know about the system and the problem, and what they would need to see to agree or to object.
- **Decision**: What is to be decided, by when, and how costly it is to reverse. Spend the reader's attention in proportion to that cost.
- **Writing task**: What to prepare or revise, the format or template, and a length budget. For a revision, the default budget is the original’s length.

## Instructions

- Develop the document from the decision down to the details.
    Open with the problem, the recommendation, and what it costs, so that a reader who stops there knows what is being asked of them.
    As you develop each part, show what it contributes to the decision before working through its details.
- State the problem before any solution.
    Say what is wrong or missing today, who is affected, and what the evidence is. State the goals as conditions a design can be checked against.
    Name what is out of scope, so the reader does not judge the design against goals it does not have.
- Let the reader’s next question guide the order.
    If the obvious approach fails, show where it fails before introducing the one that replaces it. Introduce each mechanism when the reader can see what problem it solves.
- Present the alternatives a reasonable reader would propose.
    Give each its strongest form, and include doing nothing. Compare them on the stated goals, and say what the recommendation gives up as well as what it gains.
    Describe a rejected alternative in enough detail that the reader could disagree with the rejection.
- Describe the design at the level where the decision is made.
    Give the data representation, the interfaces between parts, and what each part hides from the others. Leave to the code what the code will settle without consequence.
    Say how the design can change later: which choices are easy to revisit and which are fixed once built.
    Prefer a diagram or a short example when it shows a structure or flow that prose would have to trace.
- State each claim at the strength the evidence supports.
    Distinguish what was measured, what was prototyped, and what is expected. Give the numbers behind a claim about performance or cost.
    List the risks and open questions, and say what would settle each. Cite only sources and prior decisions the author has provided; where one is needed and you don’t have it, leave a marked placeholder.
- Name each goal, requirement, or assumption that the document refers to again, and cite it by that name.
    A name can be read where it is cited, and it stays correct when items are added or removed. Number a list only when its order matters.
- Make every sentence advance the decision.
    Cut background the reader already has, sections kept only because a template lists them, and sentences that announce or restate.
    Use one term for each concept and keep it throughout. Take the term from the codebase or the field, in its usual sense, and coin one only for a concept that has no name.
- Check the draft from the reader’s position as it unfolds.
    After the opening, can they say what is proposed and why it matters? At each choice, can they see what else was considered and why it lost?
    Could someone who was not in the discussion build from this document, and could someone who disagrees find the claim to challenge?
    Then reread for what to cut: would the reader miss this sentence?
