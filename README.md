<p align="center">
  <a href="https://github.com/Intelligent-Objects">
    <picture>
      <source media="(prefers-color-scheme: dark)" srcset="assets/readme/io-mark-on-dark.svg">
      <img alt="Intelligent Objects" src="assets/readme/io-mark-on-light.svg" width="64" height="64">
    </picture>
  </a>
</p>

<h1 align="center">Answer first.</h1>

<p align="center"><code>reply-style</code></p>

<p align="center">One idea per line. One question at the end.</p>

<p align="center">
  <img alt="Before and after reply-style. The card headline is Answer first." src="assets/social-card-before-after-1920x1080-v3c.png" width="880">
</p>

<p align="center">
  <img alt="MIT license" src="https://img.shields.io/badge/license-MIT-00D0C9.svg">
  <img alt="Works with Cursor" src="https://img.shields.io/badge/Cursor-works%20with-111111.svg">
  <img alt="Works with Claude Code" src="https://img.shields.io/badge/Claude%20Code-works%20with-111111.svg">
  <img alt="Works with Codex" src="https://img.shields.io/badge/Codex-works%20with-111111.svg">
</p>

Open-source skills for coding agents. Each skill is one folder with a `SKILL.md`. Start with [reply-style](skills/reply-style/SKILL.md).

## Install

From the project where you want the skill:

```bash
npx skills add Intelligent-Objects/agent-skills --skill reply-style
```

Needs Node.js 22.20 or later. Add `-g` for every project on this machine. Add `-a cursor`, `-a claude-code`, or `-a codex` to pick an agent. The command is the [skills CLI](https://github.com/vercel-labs/skills/blob/main/docs/commands.md). It works when the account running it can read this repository.

## Where a copy goes

Copy `skills/reply-style` into one directory the agent already scans. The folder format is the [Agent Skills specification](https://agentskills.io/specification).

| Agent | Project | Every project |
| --- | --- | --- |
| Cursor | `.agents/skills/` or `.cursor/skills/` | `~/.agents/skills/` or `~/.cursor/skills/` |
| Claude Code | `.claude/skills/` | `~/.claude/skills/` |
| Codex | `.agents/skills/` | `~/.agents/skills/` |

Cursor also loads Claude and Codex skill folders. Codex documents the paths in the table ([Build skills](https://developers.openai.com/codex/skills)). Cursor documents both of its paths ([Agent Skills](https://cursor.com/docs/skills)). The skills CLI writes a project install for Cursor and Codex to `.agents/skills/`, and a Claude Code project install to `.claude/skills/`. A global install for Cursor or Codex lands in `~/.agents/skills/`. A global Claude Code install lands in `~/.claude/skills/`. Cursor also reads `.cursor/skills/` and `~/.cursor/skills/`.

## Install the plugin

Claude Code, from a shell:

```bash
claude plugin marketplace add Intelligent-Objects/agent-skills
claude plugin install intelligent-objects-agent-skills@intelligent-objects
```

The marketplace name and the plugin name come from [`.claude-plugin/marketplace.json`](.claude-plugin/marketplace.json) and [`.claude-plugin/plugin.json`](.claude-plugin/plugin.json). Cursor's manifest is [`.cursor-plugin/plugin.json`](.cursor-plugin/plugin.json). Codex keeps a compatibility manifest at [`.codex-plugin/plugin.json`](.codex-plugin/plugin.json). The portable manifest is [`plugin.json`](plugin.json) at the repository root ([package your plugin](https://developers.openai.com/plugins/build/plugins)).

## Examples

| You say | Skill that fires | What you get |
| --- | --- | --- |
| How did the job go? | `reply-style` | The result on the first line, then one fact per line |
| Why did the build fail? | `reply-style` | The cause first, then the evidence, then one question |
| Should we ship this? | `reply-style` | Yes or no in the opening line |

### Status update

### Before

> I looked through the notes, and I can confirm the job finished cleanly, so there is nothing else to do unless you want a walkthrough.

### After

**The job finished cleanly.**

- ✅ Nothing is waiting
- 📋 The notes are in the summary

Want a walkthrough?

### Bug explanation

### Before

> I traced the failure, and the build stopped because the lockfile is out of date, so updating the lockfile and rerunning the install should clear it, unless you want me to open the log.

### After

**The build stopped because the lockfile is out of date.**

- 🔍 The install log points at the lockfile
- 🔧 Update the lockfile and rerun the install

Want the log excerpt?

### Yes or no

### Before

> Given the tradeoff, I think we should ship it, since the remaining items are copy tweaks and we can do those after release, but only if you are comfortable with that.

### After

**Yes. Ship it.**

- 📦 What is left is copy
- ⏭️ Those edits can follow the release

Comfortable shipping with the copy still open?

More copies live in [`skills/reply-style/examples.md`](skills/reply-style/examples.md).

## The rules

- Open with the answer. Bold that line only when more follows.
- One idea per line.
- One emoji, as a signpost, and never on an error.
- One question, at the end, or none.
- Spoken replies stay plain.

The full instructions are in [`skills/reply-style/SKILL.md`](skills/reply-style/SKILL.md).

## Skills

| Skill | What it does | Install |
| --- | --- | --- |
| [reply-style](skills/reply-style/) | Answer first, one idea per line, one question at the end. Use for chat replies and agent summaries. | `npx skills add Intelligent-Objects/agent-skills --skill reply-style` |

## Contributing

See [`CONTRIBUTING.md`](CONTRIBUTING.md). The README header standard is [`docs/readme-standard.md`](docs/readme-standard.md). Pull requests run the public guardrail, the skill frontmatter check, and a Markdown lint.

## License and trademarks

Skills and code are under the MIT license. See [`LICENSE`](LICENSE) and [`NOTICE`](NOTICE).

The Intelligent Objects name and the logos under [`assets/`](assets/) are trademarks of Intelligent Objects. The MIT license does not grant trademark rights.

This project is not affiliated with Cursor, Anthropic, or OpenAI.

Built by [Intelligent Objects](https://github.com/Intelligent-Objects).
