# Design Documents

A design document argues for a decision before the code exists.

## Parameters

- **Intended reader**: Who will decide or review, what they know about the system and the problem, and what they would need to see to agree or to object.
- **Decision**: What is to be decided, by when, and how costly it is to reverse. Spend the reader’s attention in proportion to that cost.
- **Writing task**: The template, when there is one.

## Instructions

- Open with the problem, the recommendation, and what it costs.
    A reader who stops there should know what is being asked of them. The main idea of each later part is what it contributes to the decision.
- State the problem before any solution.
    Say what is wrong or missing today, who is affected, and what the evidence is. State the goals as conditions a design can be checked against.
    Name what is out of scope, so the reader does not judge the design against goals it does not have.
- Present the alternatives a reasonable reader would propose.
    Give each its strongest form, and include doing nothing. Compare them on the stated goals, and say what the recommendation gives up as well as what it gains.
    Describe a rejected alternative in enough detail that the reader could disagree with the rejection.
- Describe the design at the level where the decision is made.
    Give the data representation, the interfaces between parts, and what each part hides from the others. Leave to the code what the code will settle without consequence.
    Say how the design can change later: which choices are easy to revisit and which are fixed once built.
    Prefer a diagram or a short example when it shows a structure or flow that prose would have to trace.
- Show the evidence behind each claim.
    Distinguish what was measured, what was prototyped, and what is expected. Give the numbers behind a claim about performance or cost.
    List the risks and open questions, and say what would settle each. Cite only sources and prior decisions the author has provided.
- Cut what does not advance the decision.
    This includes background the reader already has and sections kept only because a template lists them.
    Take terms from the codebase, and coin one only for a concept that has no name.
- When you check the draft, read it as someone who was not in the discussion.
    After the opening, can they say what is proposed and why it matters? At each choice, can they see what else was considered and why it lost?
    Could they build from this document, and could someone who disagrees find the claim to challenge?
