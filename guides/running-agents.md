# Running Work with Agents

This guide is for the person who directs AI agents on a project. It is not a skill, because it covers decisions that only you can make.

It is organized in three layers, from the most lasting to the most replaceable:

- The **goal** says what the work is for. It stays fixed.
- A **principle** is a judgment that holds whichever way the work is done.
- A **method** is a concrete step that serves a principle. When a method fails, replace it and leave the layers above alone.

## Goal

Get the results you want at the speed agents make possible.

An agent has no purpose of its own. It works toward whatever it was told counts as done, which can differ from what you want. Close that gap first, and add speed second. If you automate before closing it, you get wrong results faster and in larger numbers. So no gain in speed may cost the results you want.

Two principles serve the goal.

## Principle: Pin down success before you add speed

Success means what you want together with how it is verified. The check stands in for the goal, and an agent will pass whatever check you give it, so the check has to be one you trust.

Methods:

- **Write down three things before the work starts**, and keep them fixed: the outcome you want, the environment and constraints it has to hold in, and a check that an agent can run without you.
- **Have an agent interview you when you cannot yet write them.** Its questions bring out what you know and make you decide what you have not. See [When an Agent Should Ask You Questions](asking-questions.md).
- **Settle a criterion on a small piece of work** if you expect it to change. Each change makes the results produced under the old version stop counting.
- **Put the check as close to the real goal as you can afford.** A cheap check on each part can pass while the whole misses. Measuring parts separately and combining the numbers is not the same as measuring the result.
- **Keep looking at the real result yourself.** If agents report passed checks for days and the number you care about has not moved, the check has drifted from the goal. Step back and find where the time or cost actually goes.
- **Run agents in parallel only once you trust the check.** Until then you have to read every result yourself, and you are the bottleneck.

## Principle: Then let the agents run wide, with few instructions

Agents are strongest at breadth, and every instruction applies to every task. So give them wide work, and add an instruction only when it prevents a real failure.

Methods:

- **Hand over the work that benefits from breadth**: exploring several directions at once, reading the full literature and reporting what it does and does not establish, and turning a rough idea into concrete variants.
- **When you are stuck, have agents collect solutions to similar problems and adapt them.** Most new ideas already exist somewhere in a nearby form.
- **Compare what a mandatory step costs with what it catches** before you require it.
- **Replace a correction you have given twice with a mechanism**: an automated check, a fixed format, or a setting that fails loudly when it is missing. Add each mechanism at the place where a failure appeared, not in advance.

## Writing a brief

Give an agent its task in the same three layers, in the same order:

1. **Goal.** State the outcome and the check that verifies it.
2. **Principles.** State the judgments to apply: what to prefer, what must hold, and what is out of scope.
3. **Methods.** State these only where you have seen a failure or where the choice is not the agent's to make.

An agent that has the goal and the principles can usually work out the methods. A brief made mostly of methods tells the agent what to do without telling it what the work is for, so it cannot handle a case you did not foresee.

## Before you start

- Can you state the goal in one or two sentences?
- Is there a check an agent can run, and do you trust it?
- Does the check measure the result, or only its parts?
- Does each method you are prescribing prevent a failure you have seen or expect?
