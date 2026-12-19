# Software Documentation

Documentation describes software as it is.

## Parameters

- **Intended reader**: Are they deciding whether to use the software, using it for the first time, looking up a detail, or changing the code?
- **Writing task**: Where the document will live. The existing documentation is a source for both parameters.

## Instructions

- Say first what the software does and for whom, in terms the reader can follow before knowing its vocabulary.
    Then give the shortest path to a working result, and leave options and internals for later.
- Order the document by what its reader asks.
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
- Take each term from the code or the interface, so the reader can search for it.
    Where the code has none, use the term the field uses.
- Address the reader directly and give instructions in the imperative.
- Take behavior from the code or from running it.
    Put history in a changelog and plans in a roadmap, apart from the description of current behavior. When the code changes, update the documentation in the same change.
- When you check the document, read it as a newcomer and as a returning reader.
    Following only what is written, can a newcomer reach a working result?
    Can a returning reader find the detail they need from the headings alone?
