# Writing Instructions for LLMs

This repository contains reusable instructions for drafting and revising technical prose and code with an LLM.
Each set of instructions is an [Agent Skill](https://agentskills.io/specification): a folder with a `SKILL.md` whose description tells Claude when to load it.

## Structure

```text
.
├── README.md
├── PRINCIPLES.md            # Goal and principles that the skills share
├── .github/workflows/
│   └── release.yml          # Publishes the skill ZIPs on the latest release
├── Makefile                 # `make` zips each skill into dist/ for upload
├── guides/
│   └── running-agents.md    # Guide for people who direct agents on a project
└── skills/
    ├── agent-instructions/
    │   └── SKILL.md         # Instructions for writing CLAUDE.md and AGENTS.md files
    ├── code/
    │   └── SKILL.md         # Instructions for writing source code
    ├── code-docs/
    │   └── SKILL.md         # Instructions for READMEs, API docs, and guides
    ├── commit-message/
    │   └── SKILL.md         # Instructions for commit messages and PR descriptions
    ├── design-doc/
    │   └── SKILL.md         # Instructions for design docs, proposals, and RFCs
    ├── math-paper/
    │   └── SKILL.md         # Instructions for writing mathematical papers
    └── math-talk/
        └── SKILL.md         # Instructions for preparing mathematical talks
```

## Goal

The skills aim at readable articles for the stated purpose and the intended audience.
[PRINCIPLES.md](PRINCIPLES.md) states this goal and the principles the skills share. Read it before you add or change a skill.

## Guides for people

The skills are addressed to the LLM. The files in `guides/` are addressed to the person working with it.

- [Running Work with Agents](guides/running-agents.md): a goal, two principles, and their methods for directing agents and writing a brief.

## Install on claude.ai

1. Download a skill ZIP from the [latest release](https://github.com/Abastro/writing-instructions/releases/latest).
   Every push to `main` rebuilds the release, so it always matches `main`.
   To build locally instead, run `make`. It writes one ZIP per skill to `dist/`, rebuilding only the skills that changed.
2. On claude.ai, go to **Customize > Skills**, click **+**, choose **Create skill**, then **Upload a skill**, and pick a ZIP.
3. Turn the skill on. Skills enabled on your account also sync into Claude Code when you sign in with the same account.

After you edit a skill, merge the change to `main` (or run `make`) and upload the new ZIP.

The skill bodies are plain Markdown, so you can also paste them into other LLMs.
