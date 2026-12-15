# Goal and Principles of the Skills

This file says what the skills in `skills/` are for and which judgments they share. Read it before you add a skill or change one.

It uses the same layers as [Running Work with Agents](guides/running-agents.md). The goal stays fixed. A principle holds for every kind of writing the skills cover. The instructions inside each skill are the methods: they apply the principles to one kind of writing, and they are the part to replace when they fail.

## Goal

Readable articles for the stated purpose and the intended audience.

An article here is whatever a skill produces: a paper, a talk, a design document, documentation, a commit message, or code.

Readability belongs to a reader and a purpose, not to the text alone. A proof that a specialist reads easily loses a student, and a tutorial that serves a newcomer slows down someone looking up one detail. So an article is readable when its intended reader can do what they came to do with it, at the least cost in attention. Every principle below follows from that test.

## Principles for the article

1. **Settle the reader and the purpose before writing.**
   Both are inputs that the text cannot supply for itself, and every later choice depends on them. Most skills therefore open with a Parameters section, and ask for a parameter when the request leaves it out.
2. **Order the article along the reader's path.**
   Give the main idea first, so the reader knows what each part is for before working through it. Then introduce each part at the point where the reader's next question calls for it.
3. **Spend the reader's attention only on the purpose.**
   Keep a sentence when the reader would miss it. Use one term for each concept, and choose the term the reader already knows from the field or the code, so that no attention goes to decoding the wording.
4. **Write what the reader can rely on.**
   An article serves its purpose only if the reader can act on it. State each claim at the strength the evidence supports, say what was checked and what was not, and leave a marked placeholder where a fact or source is missing.
5. **Judge the draft from the reader's position.**
   The writer knows what the text means, and the reader has only the text. Most skills end with questions to ask while reading the draft as the intended reader would meet it.

## Principles for writing a skill

A skill is itself an article. Its reader is an LLM, and its purpose is to make that LLM write well, so the principles above apply to it. Two more follow from who the reader is.

6. **Say what to do, and give the judgment behind it.**
   An LLM follows a concrete positive instruction more reliably than a prohibition. A prohibition names the unwanted behavior and leaves the wanted one to guess, and it is applied even where the banned thing would have helped the reader. "Never hedge" removes a qualification that the evidence requires. "State each claim at the strength the evidence supports" produces the same cuts and keeps that qualification.
   The same reasoning excludes lists of banned words and phrases. Such a list checks the text, and the goal is about the reader. Give the question to ask instead, such as "would the reader miss this sentence?"
   Anthropic's [prompting guide](https://platform.claude.com/en/docs/build-with-claude/prompt-engineering/claude-prompting-best-practices) recommends both halves: tell the model what to do instead of what not to do, and explain the reason so the model can generalize from it.
7. **Keep each skill short, and add an instruction only for a failure you have seen.**
   Every instruction applies to every piece of writing the skill is loaded for, and takes attention from the others. When an instruction turns out not to serve the goal, remove it and leave the principles as they are.
