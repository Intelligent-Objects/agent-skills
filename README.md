# Agent skills

**Replies your agent writes that people actually read.**

![Before and after: the same answer, one of them gets read](assets/social-card-before-after-1920x1080-v3c.png)

![MIT license](https://img.shields.io/badge/license-MIT-00D0C9.svg)
![Works with Cursor](https://img.shields.io/badge/Cursor-works%20with-111111.svg)
![Works with Claude Code](https://img.shields.io/badge/Claude%20Code-works%20with-111111.svg)
![Works with Codex](https://img.shields.io/badge/Codex-works%20with-111111.svg)

Open-source skills for coding agents. Each skill is one folder with a `SKILL.md`. Start with [chat-reply-style](skills/chat-reply-style/SKILL.md): answer first, one idea per line, one question at the end.

## Install

```bash
npx skills add Intelligent-Objects/agent-skills --skill chat-reply-style
```

## Install for one agent

### Cursor

Copy `skills/chat-reply-style` to `.cursor/skills/chat-reply-style` in a project, or to `~/.cursor/skills/chat-reply-style` for every project. The plugin manifest is [`.cursor-plugin/plugin.json`](.cursor-plugin/plugin.json).

### Claude Code

Copy the same folder to `.claude/skills/chat-reply-style`, or to `~/.claude/skills/chat-reply-style`. The manifest is [`.claude-plugin/plugin.json`](.claude-plugin/plugin.json).

### Codex

Copy the folder to `.agents/skills/chat-reply-style`, or to `~/.codex/skills/chat-reply-style`. The manifest is [`.codex-plugin/plugin.json`](.codex-plugin/plugin.json).

## Examples

| You say | Skill that fires | What you get |
| --- | --- | --- |
| How did the job go? | `chat-reply-style` | The result on the first line, then one fact per line |
| Why did the build fail? | `chat-reply-style` | The cause first, then the evidence, then one question |
| Should we ship this? | `chat-reply-style` | Yes or no in the opening line |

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

More copies live in [`skills/chat-reply-style/examples.md`](skills/chat-reply-style/examples.md).

## The rules

- Open with the answer. Bold that line only when more follows.
- One idea per line.
- One emoji, as a signpost, and never on an error.
- One question, at the end, or none.
- Spoken replies stay plain.

The full instructions are in [`skills/chat-reply-style/SKILL.md`](skills/chat-reply-style/SKILL.md).

## Skills

| Skill | What it does | Install |
| --- | --- | --- |
| [chat-reply-style](skills/chat-reply-style/) | Answer first, one idea per line. Use for chat replies and agent summaries. | `npx skills add Intelligent-Objects/agent-skills --skill chat-reply-style` |

## Contributing

See [`CONTRIBUTING.md`](CONTRIBUTING.md). Pull requests run the public guardrail, the skill frontmatter check, and a Markdown lint.

## License and trademarks

Skills and code are under the MIT license. See [`LICENSE`](LICENSE) and [`NOTICE`](NOTICE).

The Intelligent Objects name and the logos under [`assets/`](assets/) are trademarks of Intelligent Objects. The MIT license does not grant trademark rights.

This project is not affiliated with Cursor, Anthropic, or OpenAI.

Built by [Intelligent Objects](https://github.com/Intelligent-Objects).
