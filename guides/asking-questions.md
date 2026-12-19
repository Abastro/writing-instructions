# When an Agent Should Ask You Questions

This guide is for the person who gives work to an AI agent. It tells you when to have the agent interview you, and gives the instruction to paste.

Have the agent ask before the work starts, only about what you alone know, and only when a wrong guess is costly to find. Otherwise have it decide and list its assumptions.

The evidence behind each rule is in the [survey](../research/asking-questions.md).

## Pick a mode

| | Quick job | Work that must fit you |
| --- | --- | --- |
| Use when | The result is short, and a wrong guess is cheap to spot and redo. | Your preferences are the quality, or the result is long to review. A paper, a design, a spec. |
| Questions | None. | An interview before any work. |
| The agent | Decides everything and ends with its assumptions. | Follows the steps below. |

## Steps for work that must fit you

1. **Read first.** The agent reads the material and never asks what it can find there.
2. **Ask before starting.** It asks 2 to 4 open questions per round about the goal, the reader, the claims and the constraints. Each question carries its recommended answer.
3. **Stop when the questions turn trivial.** Each round builds on your answers. End the rounds when you would answer mostly "you decide".
4. **List the assumptions.** The agent states what it will assume for everything it did not ask, and you correct the wrong ones.
5. **Confirm an outline.** It writes a short outline, and you approve it.
6. **Draft without interruptions.** It notes new assumptions and lists them at the end. It stops only for a missing input.

## What makes a question worth asking

- Only you can answer it. The files and the web cannot.
- Your answer would change the structure or the claims.
- You can answer it from what you know now. For style, ask to see two samples and react to them.
- It has no obvious answer. "Is security important?" fails this test.
- It makes you think. Open questions beat fill-in-the-blank ones.

## Instructions to paste

For a quick job:

```text
Do not ask me questions. Decide anything unclear yourself, and end with a short list of the assumptions you made.
```

For work that must fit you:

```text
Before you start, interview me.

1. Read the material I gave you first. Do not ask what you can find there.
2. Ask 2 to 4 open questions per round about the goal, the reader, the main claims and the constraints. Give your recommended answer with each question.
3. Ask only what would change the structure or the claims. Decide the rest yourself.
4. Build each round on my answers. Continue until I say the questions have turned trivial.
5. Then list the assumptions you will make for everything you did not ask, and wait for my corrections.
6. Then write a short outline and wait for my approval.
7. While drafting, do not stop to ask unless an input is missing. Note each new assumption and list them all at the end.
```

## Why these rules

| Rule | Evidence |
| --- | --- |
| Tell the agent to ask | Models do not ask unless prompted, and asking improved results on underspecified coding tasks by up to 74% ([Ambig-SWE](https://arxiv.org/abs/2502.13069)). |
| Ask before starting | Clarifying the goal loses nearly all value after 10% of the work. Clarifying past the midpoint is worse than never asking ([timing study](https://arxiv.org/abs/2605.07937)). |
| Ask few, good questions | 3.0 questions matched the result of 5.1 ([Asking What Matters](https://arxiv.org/abs/2604.14624)). "2-4 deep questions beat 10 obvious ones" ([spec interview plugin](https://jaykim88.github.io/AI-LEARNING-NOTE/learnings/2026-02-03-spec-interview-plugin-implementation)). |
| Ask open questions | 74% of people said answering made them think about their request in new ways. Fill-in-the-blank questions were not valued ([document study](https://arxiv.org/abs/2407.12017)). |
| Skip questions for quick jobs | The benefit of questions was no longer significant once people refined the result ([document study](https://arxiv.org/abs/2407.12017)). Practitioners skip the interview for small or clear tasks ([VelvetShark](https://velvetshark.com/stop-prompting-claude-code-let-it-interview-you)). |
| Read first, recommend an answer | Both come from the widely used "grill me" skill ([Matt Pocock](https://www.aihero.dev/my-grill-me-skill-has-gone-viral.md)). |
| Stop at diminishing returns | Shared skills stop there, or when the person mostly answers "up to you" ([interview protocol](https://cdn.jsdelivr.net/npm/claude-code-skills@0.5.0/data/skills/gepetto/references/interview-protocol.md)). |
| List the assumptions | Guides advise correcting assumptions before the agent starts ([Software Mansion](https://agentic-engineering.swmansion.com/becoming-productive/what-not-to-do/)). |

## Limits

- The coding studies use simulated users. The studies with real people cover one-page documents, not papers.
- Two rules are untested: letting you judge when to stop, and reacting to style samples.
- The sources were read on 19 December 2026.
