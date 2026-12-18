# Writing Instructions for LLMs

This repository contains reusable instructions for drafting and revising technical prose and code with an LLM.
Each set of instructions is an [Agent Skill](https://agentskills.io/specification): a folder with a `SKILL.md` whose description tells Claude when to load it.

## Structure

```text
.
├── README.md
├── PRINCIPLES.md            # Goal and principles that the skills share
├── .github/workflows/
│   └── release.yml          # Publishes the skill ZIPs for a version tag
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
   Each release's notes list the pull requests merged since the one before it.
   To build from `main` instead, run `make`. It writes one ZIP per skill to `dist/`, rebuilding only the skills that changed.
2. On claude.ai, go to **Customize > Skills**, click **+**, choose **Create skill**, then **Upload a skill**, and pick a ZIP.
3. Turn the skill on. Skills enabled on your account also sync into Claude Code when you sign in with the same account.

When a new release comes out, or after you run `make` on your own edits, upload the new ZIP.

## Versions and releases

All skills share one version, `vMAJOR.MINOR.PATCH`, and a release holds every skill's ZIP.
Publishing a version such as `v1.2.0` builds the ZIPs and publishes them on a release of that name.
Pick the next version by the largest change since the last release:

- **MAJOR**: a skill is removed or renamed, or a skill's scope changes so that it loads for different tasks.
- **MINOR**: a skill is added, or a skill gains or changes an instruction.
- **PATCH**: wording, typo, or formatting fixes that do not change what a skill asks for.

To publish a release of the latest `main`, either:

- On GitHub, open **Actions**, choose **Release skills**, click **Run workflow**, enter the version (such as `v1.2.0`), and run it on `main`. This works in a phone's browser too.
- Or tag `main` and push the tag:

  ```sh
  git switch main && git pull
  git tag v1.2.0
  git push origin v1.2.0
  ```

The skill bodies are plain Markdown, so you can also paste them into other LLMs.
