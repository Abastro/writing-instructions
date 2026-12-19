# When an Agent Should Ask You Questions

This guide is for the person who gives work to an AI agent. It extends Principle 1 of [Running Work with Agents](running-agents.md), and it uses the same three layers: a goal, a principle, and methods that can be replaced.

The evidence behind the methods is in the [survey](../research/asking-questions.md).

## Goal

Get the results you want at the speed agents make possible.

An interview serves this goal by pinning down success before the work starts. You often cannot state the goal in full beforehand. Part of it you know and have not said, and part of it you have not decided. The agent's questions bring out the first part and make you decide the second.

## Principle: Have the agent ask for what only you can supply, before the work, in proportion to what a wrong guess costs

The principle holds three judgments.

- **Only you.** Your attention is the scarce resource. What the files or the web can answer, the agent finds for itself.
- **Before the work.** The goal shapes everything built on it, so a question about the goal is worth the most at the start.
- **In proportion.** A wrong guess in a short result costs one retry. A wrong guess in a paper costs a full reading to find. Where you would refine the result anyway, questions add little.

## Methods

Each method has a source in the survey. Replace one when it fails, and leave the principle alone.

### Choose how much to ask

| | Quick job | Work that must fit you |
| --- | --- | --- |
| Use when | The result is short, and a wrong guess is cheap to spot and redo. | Your preferences are the quality, or the result is long to review. A paper, a design, a spec. |
| Questions | None. | An interview before any work. |
| The agent | Decides everything and ends with its assumptions. | Follows the steps below. |

### Run the interview

1. **Read first.** The agent reads the material and asks only what it cannot find there.
2. **Ask before starting.** It asks 2 to 4 open questions per round about the goal, the reader, the claims, the constraints, and the check that will show the result is right. Each question carries its recommended answer.
3. **Answer, or hand the choice back.** Where you have no preference, say "you decide". Each round builds on your answers.
4. **Stop at diminishing returns.** The interview ends when further questions would not change the work, or when you answer mostly "you decide".
5. **List the assumptions.** The agent states what it will assume for everything it did not ask, and you correct the wrong ones.
6. **Confirm the brief.** It writes the outcome, the constraints, and the check as a short outline, and you approve it. These are the three things the agents guide asks you to write down.
7. **Work without interruptions.** The agent notes new assumptions and lists them with the result. It stops only for a missing input.

### Know your part

| You | The agent |
| --- | --- |
| Choose how much to ask. | Reads the material first. |
| Answer the questions. | Chooses the questions that would change the work. |
| Correct the assumptions. | Recommends an answer to each question. |
| Approve the brief. | Follows up on vague or conflicting answers. |
| | Lists its assumptions and writes the brief. |

### Judge a question

A question is worth your attention when it passes these tests. Tell the agent when its questions fail them.

- Only you can answer it.
- Your answer would change the structure or the claims.
- You can answer it from what you know now.
- It has no obvious answer. "Is security important?" fails this test.
- It makes you think. Open questions beat fill-in-the-blank ones.

### Keep an answer you give twice

When you give the same answer in two interviews, write it into the project's instructions. The agents guide says to replace a correction you have given twice with a mechanism, and a repeated answer is the same case.

### Instructions to paste

With the `interview` skill installed, "interview me before you start" is enough. Without it, paste one of these.

For a quick job:

```text
Decide anything unclear yourself, and end with a short list of the assumptions you made.
```

For work that must fit you:

```text
Before you start, interview me.

1. Read the material I gave you first, and ask only what you cannot find there.
2. Ask 2 to 4 open questions per round about the goal, the reader, the main claims, the constraints, and how I will check the result. Give your recommended answer with each question.
3. Ask only what would change the structure or the claims. Decide the rest yourself.
4. Build each round on my answers. Continue until further questions would not change the work, or until I answer mostly "you decide".
5. Then list the assumptions you will make for everything you did not ask, and wait for my corrections.
6. Then write the outcome, the constraints, and the check as a short outline, and wait for my approval.
7. While working, proceed on a stated assumption unless an input is missing. List every new assumption with the result.
```

## Evidence for the methods

| Method | Evidence |
| --- | --- |
| Tell the agent to ask | Models do not ask unless prompted, and asking improved results on underspecified coding tasks by up to 74% ([Ambig-SWE](https://arxiv.org/abs/2502.13069)). |
| Ask before starting | Clarifying the goal loses nearly all value after 10% of the work. Clarifying past the midpoint is worse than never asking ([timing study](https://arxiv.org/abs/2605.07937)). |
| Ask few, good questions | 3.0 questions matched the result of 5.1 ([Asking What Matters](https://arxiv.org/abs/2604.14624)). "2-4 deep questions beat 10 obvious ones" ([spec interview plugin](https://jaykim88.github.io/AI-LEARNING-NOTE/learnings/2026-02-03-spec-interview-plugin-implementation)). |
| Ask open questions | 74% of people said answering made them think about their request in new ways. Fill-in-the-blank questions were not valued ([document study](https://arxiv.org/abs/2407.12017)). |
| Skip questions for quick jobs | The benefit of questions was no longer significant once people refined the result ([document study](https://arxiv.org/abs/2407.12017)). Practitioners skip the interview for small or clear tasks ([VelvetShark](https://velvetshark.com/stop-prompting-claude-code-let-it-interview-you)). |
| Read first, recommend an answer | Both come from the widely used "grill me" skill ([Matt Pocock](https://www.aihero.dev/my-grill-me-skill-has-gone-viral.md)). |
| Stop at diminishing returns | Shared skills stop there, or when the person mostly answers "up to you" ([interview protocol](https://cdn.jsdelivr.net/npm/claude-code-skills@0.5.0/data/skills/gepetto/references/interview-protocol.md)). |
| List the assumptions | Guides advise correcting assumptions before the agent starts ([Software Mansion](https://agentic-engineering.swmansion.com/becoming-productive/what-not-to-do/)). |

The coding studies use simulated users. The studies with real people cover one-page documents, not papers. The sources were read on 19 December 2026.
