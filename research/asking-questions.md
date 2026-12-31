# Survey: When Agents Should Ask People Questions

This survey is the evidence behind the guide [When an Agent Should Ask You Questions](../guides/asking-questions.md). It records what practitioners report and what research shows, as read on 19 December 2026.

## Summary

An agent should ask when the missing information is the goal or the person's preferences, and it should ask before the work starts. For quick jobs that are cheap to redo, it should decide and list its assumptions.

- Asking raises results on underspecified tasks, and the quality of the questions matters more than their number.
- Questions about the goal lose almost all value after the first 10% of the work. A question asked past the midpoint did worse than no question.
- People value open, thought-provoking questions more than plain information gathering.

## What practitioners report

The dominant pattern is an interview before the work, ending in a written spec. These are individual accounts and shared skills, not controlled comparisons.

| Practice | What is reported | Source |
| --- | --- | --- |
| Interview, then spec | The technique is credited to Thariq, an Anthropic engineer on Claude Code. Start from a one-sentence spec and have the agent interview you "until it's complete". The author reports 32 questions, a 157-line spec, and a working tool in one shot. He usually gets 20 to 30 questions, implements in a fresh session, and skips the interview for small or clear tasks. | [VelvetShark](https://velvetshark.com/stop-prompting-claude-code-let-it-interview-you) |
| "Grill me" skill | Four sentences. Interview relentlessly until shared understanding. Walk each branch of the design tree, resolving dependencies one by one. Explore the codebase instead of asking when it can answer. Give a recommended answer with each question. Sessions often last about 45 minutes, and the author also uses it outside coding. | [Matt Pocock](https://www.aihero.dev/my-grill-me-skill-has-gone-viral.md) |
| One question per turn | Variants of "grill me" add "ask the questions one at a time". One forbids bundling several questions into a turn. | [Kjetil J.D.](https://kjetiljd.github.io/ai-for-coding/tips/036-get-grilled-by-the-inverse-rubber-duck/), [charly-vibes](https://charly-vibes.github.io/incitaciones/content/prompt-task-grill-me.md) |
| Rounds of 2 to 4 questions | Skills built on Claude Code's question tool ask 2 to 4 open questions per round. One plans 3 to 5 rounds for simple features and 5 to 8 for complex projects. | [spec interview plugin](https://jaykim88.github.io/AI-LEARNING-NOTE/learnings/2026-02-03-spec-interview-plugin-implementation), [interview protocol](https://cdn.jsdelivr.net/npm/claude-code-skills@0.5.0/data/skills/gepetto/references/interview-protocol.md) |
| Stopping rules | "Stop when diminishing returns." Stop when the agent could write the plan without assumptions. Stop if the person mostly answers "I don't know" or "Up to you". | Same two skills |
| Question quality | Avoid questions with an obvious answer, such as "Is security important?". Offer options with real trade-offs. "2-4 deep questions beat 10 obvious ones." | [spec interview plugin](https://jaykim88.github.io/AI-LEARNING-NOTE/learnings/2026-02-03-spec-interview-plugin-implementation) |
| Assumption lists | Ask the agent to list its assumptions before it starts. One skill rates each assumption by confidence and impact, and stops to ask about the low-confidence ones. | [Software Mansion guide](https://agentic-engineering.swmansion.com/becoming-productive/what-not-to-do/), [surface-assumptions skill](https://www.skills.lc/rahulsub/code-practices-plugin/rahulsub-code-practices-plugin-skills-surface-assumptions-skill-md) |

The authors credit the person's own thinking as much as the agent's knowledge. VelvetShark writes that "the back and forth forces you to clarify your thinking", and that about a third of the questions were more detailed than his thinking or surprising. Pocock compares the skill to rubber ducking.

Two points of friction appeared.

- Cost. A [plan mode benchmark](https://runpod-labs.github.io/planmode-bench) on 22 tasks found the same 87% score with and without planning, at 122% more cost and 79% more time. It tested planning on specified tasks, not interviews.
- Pacing. A [Claude Code feature request](https://github.com/anthropics/claude-code/issues/118247) reportedly asks to lift the cap of four questions per call, because each extra round costs a wait. The page could not be opened.

No source complained that agents ask too many questions. A [developer's note](https://cmdr2.github.io/notes/2026/04/1777187990/) says the opposite: Copilot and Claude ask a few follow-up questions "but not enough".

## What research shows

Coding studies agree that asking helps on underspecified tasks, and they all use simulated users. The studies with real people cover short documents and personal decisions.

| Study | Users | Finding |
| --- | --- | --- |
| [Ambig-SWE](https://arxiv.org/abs/2502.13069) (ICLR 2026) | Simulated | On underspecified GitHub issues, interaction improves performance by up to 74% over not interacting. Models do not ask unless prompted to. Only two Claude models told underspecified tasks apart well, at 89% and 84% accuracy. One model asked 50% more questions than another for a similar result. |
| [ClarEval](https://arxiv.org/abs/2603.00187) (2026) | Simulated | GPT-4o passes 89.02% of clarified tasks and 8.94% of the same tasks under ambiguity. |
| [Ask or Assume?](https://arxiv.org/abs/2603.26233) (EMNLP 2026) | Simulated | With Claude Sonnet 4.5, 54.80% of underspecified tasks are resolved without asking. A scaffold that separates detecting gaps from coding reaches 69.40%, and asks less on simple tasks. A baseline prompted to interact reaches 70.40%. |
| [Asking What Matters](https://arxiv.org/abs/2604.14624) (2026) | Simulated | One batch of questions before implementation. No questions: 22.4%. GPT-5 with 5.1 questions: 35.6%. A trained asker with 3.0 questions: 36.8%. Full issue: 41.6%. Good questions are relevant to the task and answerable by the user. |
| [Ask Early, Ask Late, Ask Right](https://arxiv.org/abs/2605.07937) (2026) | Injected answers | Goal clarification loses nearly all value after 10% of execution. Input clarification keeps value to about 50%. Clarifying past the midpoint is worse than never asking. |
| [Follow-Up Questions Improve Documents](https://arxiv.org/abs/2407.12017) (2024) | Real | 65 people answered three questions before a one-page document was written. In 71 comparisons, 41 preferred that version and 25 the version written without questions. The gap was no longer significant after both versions were refined. 74% agreed that answering made them think about the request in new ways. A pilot found that fill-in-the-blank questions were not valued. |
| [Thinking Assistants](https://arxiv.org/abs/2312.06024) (2023) | Real, N=80 | On a personal career question, questions informed by expert knowledge plus advice produced more reflective thinking than only asking, only advising, or neither. The quality of the decision was not measured. |
| [Co-Writing with AI, on Human Terms](https://arxiv.org/abs/2504.12488) (2025) | Real, 15 writers interviewed | Content-focused writers such as academics prioritize ownership during planning, because their ownership comes from the ideas and structure, not the style. |

The timing study also watched 300 sessions where models chose when to ask. GPT-5.2 asked in 52% of sessions, Claude Sonnet 4.5 in 23%, and Gemini 3 Flash in none. First questions came around the midpoint, which is too late for goal questions.

No study found here tests an interview before a long document such as a research paper.

## How to decide whether to ask

The number of questions should grow with how much of the quality is fit to the person, and with how costly a wrong guess is to find and redo. Five checks turn that into a decision.

| Check | If yes | Basis |
| --- | --- | --- |
| Can the agent find the answer in the code, the files or the web? | Investigate, do not ask. | "Grill me" rule |
| Is the missing thing the goal or a constraint? | Ask before starting. | Timing study |
| Can the person answer from memory? | Ask directly. If not, show two contrasting samples and ask for a reaction. | Answerability finding; the samples part is reasoning |
| Is a wrong guess cheap to notice and redo? | Decide, and list the assumption. | Assumption-list practice. In the document study, refining closed the gap left by not asking. |
| Does the person still need to work out the answer? | Ask open questions and follow up on the answers. | Real-user document and decision studies |

Two kinds of question follow from the last three rows. A fetching question collects an answer the person already has, so it should be closed, few and carry a default. A thinking question helps the person form an answer, so it should be open and allow pushback.

Quick jobs need at most fetching questions. Work where the person's preferences are the quality, such as a paper, needs thinking questions first.

## A loop for each level of quality

A quick job gets no interview. The agent decides everything and ends its result with the assumptions it made.

Work that must fit the person, such as a paper, follows these steps.

1. The agent reads the available material first, so it never asks what it can find.
2. It asks a batch of open questions on the goal, the reader, the claims and the constraints. A question that only confirms something the person already knows carries the agent's guess. Each question accepts "you decide".
3. It asks further rounds that build on the answers. The person ends the rounds when the questions turn trivial.
4. It lists its assumptions for everything it did not ask about, and the person corrects the wrong ones.
5. It writes a short spec or outline, and the person confirms it.
6. It drafts. During drafting it asks only about missing inputs, and only in the first half. Otherwise it assumes and flags.
7. For style, it shows contrasting samples and asks for a reaction.

Steps 1 to 5 follow established practice, with one change in step 2: the shared skills give a recommended answer with every question, and here the open questions carry none. The change is reasoning from the two kinds of question above, since a recommendation given first can stand in for the thinking an open question is asked for. Step 6 follows the timing study. In the shared skills the agent judges when to stop, so letting the person judge in step 3 is a variation. Step 7 is untested.

## Open questions

- Does an interview improve a long document such as a paper? The real-user evidence stops at one-page documents.
- Does the gain come from the agent learning the person's preferences, or from the person thinking harder? Practitioners credit both, and no study found separates the two.
- Is one question at a time better than rounds of several? Practitioners are split, and no comparison was found.
- Should a question carry the agent's recommended answer? The "grill me" skill gives one with every question, and no study found tests the practice.
- Who should judge when to stop? The skills let the agent judge by diminishing returns. No comparison with the person judging was found.
- What does over-asking cost a real person? No measurement was found. [When Should AI Agents Ask?](https://arxiv.org/abs/2610.41129) models several agents sharing one person, and finds the best time to ask depends on all the waiting questions.

## Sources

Opened and read on 19 December 2026, with one exception. The GitHub issue could not be opened and is known only from a search summary. For When Should AI Agents Ask?, only the abstract was read. The posts and the Follow-Up Questions paper were read in full, and the other papers in the abstract and the passages cited here.

Practitioner sources

- [Stop prompting Claude Code, let it interview you](https://velvetshark.com/stop-prompting-claude-code-let-it-interview-you), VelvetShark
- [My grill-me skill has gone viral](https://www.aihero.dev/my-grill-me-skill-has-gone-viral.md), Matt Pocock
- [Get grilled by the inverse rubber duck](https://kjetiljd.github.io/ai-for-coding/tips/036-get-grilled-by-the-inverse-rubber-duck/)
- [Grill-me prompt variant](https://charly-vibes.github.io/incitaciones/content/prompt-task-grill-me.md)
- [Spec interview plugin notes](https://jaykim88.github.io/AI-LEARNING-NOTE/learnings/2026-02-03-spec-interview-plugin-implementation)
- [Interview protocol](https://cdn.jsdelivr.net/npm/claude-code-skills@0.5.0/data/skills/gepetto/references/interview-protocol.md)
- [What not to do](https://agentic-engineering.swmansion.com/becoming-productive/what-not-to-do/), Software Mansion
- [Surface assumptions skill](https://www.skills.lc/rahulsub/code-practices-plugin/rahulsub-code-practices-plugin-skills-surface-assumptions-skill-md)
- [AskUserQuestion: allow more than 4 questions per call](https://github.com/anthropics/claude-code/issues/118247)
- [Is plan mode worth it?](https://runpod-labs.github.io/planmode-bench)
- [cmdr2 note, April 2026](https://cmdr2.github.io/notes/2026/04/1777187990/)

Research

- [Ambig-SWE: Interactive Agents to Overcome Underspecificity in Software Engineering](https://arxiv.org/abs/2502.13069), Vijayvargiya et al.
- [ClarEval](https://arxiv.org/abs/2603.00187), Li, Wu and Chang
- [Ask or Assume? Uncertainty-Aware Clarification-Seeking in Coding Agents](https://arxiv.org/abs/2603.26233), Edwards and Schuster
- [Asking What Matters: Reward-Driven Clarification for Software Engineering Tasks](https://arxiv.org/abs/2604.14624), Vijayvargiya, Viswanathan and Neubig
- [Ask Early, Ask Late, Ask Right](https://arxiv.org/abs/2605.07937), Gulati et al.
- [When Should AI Agents Ask? Clarification Requests Under Limited Human Attention](https://arxiv.org/abs/2610.41129), Wang, Liu and Wang
- [Follow-Up Questions Improve Documents Generated by Large Language Models](https://arxiv.org/abs/2407.12017), Tix
- [Thinking Assistants](https://arxiv.org/abs/2312.06024), Park, Subramonyam and Kulkarni
- [Co-Writing with AI, on Human Terms](https://arxiv.org/abs/2504.12488), Reza et al.
