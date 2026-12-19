# Writing Instructions for LLMs

This repository contains reusable instructions for drafting and revising technical prose and code with an LLM.
Each set of instructions is an [Agent Skill](https://agentskills.io/specification): a folder with a `SKILL.md` whose description tells Claude when to load it.

## Structure

```text
.
├── README.md
├── PRINCIPLES.md            # Goal and principles that the skills share
├── .claude-plugin/
│   └── marketplace.json     # Lists the skills as one plugin, fetched from the stable branch
├── .github/workflows/
│   └── release.yml          # Publishes a version: skill ZIPs and the stable branch
├── Makefile                 # `make` zips each skill into dist/ for upload
├── guides/
│   ├── running-agents.md    # Guide for people who direct agents on a project
│   └── asking-questions.md  # Guide on when to have an agent interview you
├── research/
│   └── asking-questions.md  # Survey of sources behind that guide
└── skills/
    ├── agent-instructions/
    │   └── SKILL.md         # Instructions for writing CLAUDE.md and AGENTS.md files
    ├── code/
    │   └── SKILL.md         # Instructions for writing source code
    ├── interview/
    │   └── SKILL.md         # Instructions for interviewing the user before the work
    └── writing/
        ├── SKILL.md         # Instructions that hold for every prose format
        └── references/      # One file per format, read along with SKILL.md
            ├── code-docs.md       # READMEs, API docs, and guides
            ├── commit-message.md  # Commit messages and PR descriptions
            ├── design-doc.md      # Design docs, proposals, and RFCs
            ├── math-paper.md      # Mathematical papers
            └── math-talk.md       # Mathematical talks
```

## Goal

The skills aim at readable articles for the stated purpose and the intended audience.
[PRINCIPLES.md](PRINCIPLES.md) states this goal and the principles the skills share. Read it before you add or change a skill.

The `writing` skill states once the instructions that every prose format shares, and each file in its `references/` folder holds only what its format adds or changes.
To cover a new format, add a file there and a row to the table in `skills/writing/SKILL.md`.

## Guides for people

The skills are addressed to the LLM. The files in `guides/` are addressed to the person working with it.

- [Running Work with Agents](guides/running-agents.md): a goal, two principles, and their methods for directing agents and writing a brief.
- [When an Agent Should Ask You Questions](guides/asking-questions.md): when to have an agent interview you before it works, and what your part of the interview is. The `interview` skill holds the agent's side.

## Research behind the instructions

The files in `research/` record the sources and evidence that a guide or skill rests on, so that the reasons for its rules can be checked and revised.

- [Survey: When Agents Should Ask People Questions](research/asking-questions.md): practitioner reports and studies behind the `interview` skill and the guide on asking questions.

## Install on claude.ai

### As a plugin, which updates itself

This repository is a plugin marketplace with one plugin, `writing-instructions`, that holds all the skills.
The plugin follows the `stable` branch, which moves only when a new version is released.

1. On claude.ai, go to **Customize > Plugins**, choose **Add**, then **Add marketplace**, and enter `Abastro/writing-instructions`.
2. Add the `writing-instructions` plugin. Its skills appear under **Customize > Skills** as `writing-instructions:code` and so on.
3. On the marketplace, turn on **Sync automatically**, or choose **Check for updates** after a release.

Plugins on your account also sync into Claude Code when you sign in with the same account.
If you uploaded the skills as ZIPs before, remove those copies so that each skill is loaded once.

### As separate skill ZIPs

1. Download a skill ZIP from the [latest release](https://github.com/Abastro/writing-instructions/releases/latest).
   Each release's notes list the pull requests merged since the one before it.
   To build from `main` instead, run `make`. It writes one ZIP per skill to `dist/`, rebuilding only the skills that changed.
2. On claude.ai, go to **Customize > Skills**, click **+**, choose **Create skill**, then **Upload a skill**, and pick a ZIP.
3. Turn the skill on.

An uploaded skill does not update. When a new release comes out, remove the old skill and upload the new ZIP.

## Versions and releases

All skills share one version, `vMAJOR.MINOR.PATCH`, and a release holds every skill's ZIP.
Publishing a version such as `v1.2.0` builds the ZIPs and publishes them on a release of that name.
If it is the newest version, the `stable` branch moves to it, with a `.claude-plugin/plugin.json` that carries the version, and plugin installs pick it up.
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

The skill bodies are plain Markdown, so you can also paste them into other LLMs. For a prose format, paste `skills/writing/SKILL.md` together with the format's file.
