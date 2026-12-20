---
name: code-docs
description: Use when writing or revising software documentation such as a README, API reference, doc comments, tutorial, or how-to guide. Guides what to cover, in what order, and how to keep it true to the code.
---

# Software Documentation

Documentation describes software as it is. For a design not yet built or a decision not yet made, use `design-doc`.

## Parameters

Before writing, determine these parameters. Take them from the request, the project's instructions, or the existing documentation. If either is still unclear, ask before you start. When the request is brief and the document must fit the author's preferences, use the `interview` skill to ask.

- **Intended reader**: Who will read the document and what they came to do. Are they deciding whether to use the software, using it for the first time, looking up a detail, or changing the code? What do they already know?
- **Documentation task**: What to write or revise, where it will live, and its format. For a revision, the default is to keep the original’s structure and length.

## Instructions

- Develop the document from the main idea down to the details.
    Say first what the software does and for whom, in terms the reader can follow before knowing its vocabulary.
    Then give the shortest path to a working result, and leave options and internals for later.
- Let the reader’s next question guide the order.
    A newcomer asks what it is, whether it fits their problem, how to install it, and how to run it. Answer in that order.
    In a reference, order entries the way the reader will look them up, and give every entry the same shape.
- Write for one purpose at a time.
    A tutorial leads a newcomer through one working example. A how-to guide solves a stated problem. A reference describes what exists. An explanation gives the reasons behind the design.
    When a page starts serving two of these, split it and link the parts.
- Show an example before the general rule.
    Choose the smallest example that runs as written and makes the common case visible. Show the output when it tells the reader they succeeded.
    Run each command and code sample. Mark the ones you could not run.
- Document what the reader cannot see from the signature.
    For a function or type, state what the caller must supply, what they receive, what can fail, and any effect beyond the return value.
    Give units, ranges, defaults, and who owns a resource. Leave out what the names and types already say.
- Use one term for each concept and keep it throughout.
    Take the term from the code or the interface, so the reader can search for it. Where the code has none, use the term the field uses, in its usual sense, instead of an everyday substitute or a coinage. Define a term at its first use when the reader may not know it.
- Name each rule, assumption, or requirement that other text refers to, and cite it by that name.
    A name can be read where it is cited, and it stays correct when items are added or removed. Number a list only when its order matters.
- Make every sentence serve the reader’s task.
    Cut announcements and restatements. State each claim at the strength the code supports.
    Address the reader directly and give instructions in the imperative.
- Describe the software as it is.
    Take behavior from the code or from running it, and flag anything you inferred without checking. Where a fact is needed and you don’t have it, leave a marked placeholder.
    Put history in a changelog and plans in a roadmap, apart from the description of current behavior. When the code changes, update the documentation in the same change.
- Check the document from the reader’s position as it unfolds.
    Following only what is written, can a newcomer reach a working result? At each step, do they have what it requires?
    Can a returning reader find the detail they need from the headings alone?
    Then reread for what to cut: would the reader miss this sentence?
