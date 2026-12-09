# Running Work with Agents

This guide is for the person who directs AI agents on a project. It is not a skill, because it covers decisions that only you can make.

## Goal

Get the results you want at the speed agents make possible.

An agent has no purpose of its own. It works toward whatever it was told counts as done, which can differ from what you want. Close that gap first, and add speed second. If you automate before closing it, you get wrong results faster and in larger numbers.

## 1. Pin down success before you add speed

Before the work starts, write down three things and keep them fixed:

- **What you want.** State the outcome, not the steps.
- **Where it has to hold.** Name the environment, the inputs, and the constraints.
- **How it will be verified.** Choose a check that an agent can run without you.

Each time one of these changes, the results produced under the old version stop counting. If you expect a criterion to change, settle it on a small piece of work before you scale up.

The check stands in for the goal, and an agent will pass whatever check you give it. Two habits keep the check honest:

- **Put the check as close to the real goal as you can afford.** A cheap check on each part can pass while the whole misses. Measuring parts separately and combining the numbers is not the same as measuring the result.
- **Keep looking at the real result yourself.** If agents report passed checks for days and the number you care about has not moved, the check has drifted from the goal. Step back and find where the time or cost actually goes.

Run agents in parallel only once you trust the check. Until then you have to read every result yourself, and you are the bottleneck.

## 2. Then let the agents run wide, with few instructions

Once success is pinned down, give agents the work that benefits from breadth:

- exploring several directions at once,
- reading the full literature and reporting what it does and does not establish,
- turning a rough idea into concrete variants.

When you are stuck, have agents collect solutions to similar problems and adapt them. Most new ideas already exist somewhere in a nearby form.

Keep the instructions few. Every instruction applies to every task, so one that prevents no real failure only slows the work. Before making a step mandatory, compare what it costs with what it catches.

When you give the same correction twice, stop writing it as a sentence. Replace it with a mechanism: an automated check, a fixed format, or a setting that fails loudly when it is missing. Add each mechanism at the place where a failure appeared, not in advance.

## Before you start

- Can you state the goal in one or two sentences?
- Is there a check an agent can run, and do you trust it?
- Does the check measure the result, or only its parts?
- Does each instruction you are giving prevent a failure you have seen or expect?
