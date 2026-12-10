<p align="center">
  <img alt="reply-style, from Intelligent Objects. The headline is Answer first. The card shows an example reply before and after." src="assets/social-card-before-after-1920x1080-v3c.png" width="880">
</p>

<p align="center">
  Example reply. The launch notes on the card are illustrative.
</p>

<p align="center">
  <a href="LICENSE"><img alt="MIT license" src="https://img.shields.io/badge/license-MIT-00d0c9?style=flat&amp;labelColor=111111"></a>
  <a href="#where-a-copy-goes"><img alt="Works with Cursor" src="https://img.shields.io/badge/Cursor-works%20with-00d0c9?style=flat&amp;labelColor=111111"></a>
  <a href="#where-a-copy-goes"><img alt="Works with Claude Code" src="https://img.shields.io/badge/Claude%20Code-works%20with-00d0c9?style=flat&amp;labelColor=111111"></a>
  <a href="#where-a-copy-goes"><img alt="Works with Codex" src="https://img.shields.io/badge/Codex-works%20with-00d0c9?style=flat&amp;labelColor=111111"></a>
</p>

Open-source skills for coding agents. **reply-style** makes an agent answer first, keep one idea per line, and ask at most one question at the end. [Read the skill](skills/reply-style/SKILL.md).

## Install

From the project where you want the skill:

```bash
npx skills add Intelligent-Objects/agent-skills --skill reply-style
```

Needs Node.js 22.20 or later. Add `-g` for every project on this machine. Add `-a cursor`, `-a claude-code`, or `-a codex` to pick an agent. The command is the [skills CLI](https://github.com/vercel-labs/skills/blob/main/docs/commands.md).

Verified with the skills CLI for Cursor, Claude Code, and Codex (project and global, `--copy`), and with Claude Code 2.1.337 (`plugin validate`, then installing `intelligent-objects-agent-skills@intelligent-objects` from a local clone).

Changes are listed in [`CHANGELOG.md`](CHANGELOG.md).

Update a skills CLI copy:

```bash
npx skills update
```

Add `-g` when you installed with `-g`. The command is the [skills CLI](https://github.com/vercel-labs/skills/blob/main/docs/commands.md).

## Where a copy goes

Copy `skills/reply-style` into one directory the agent already scans. The folder format is the [Agent Skills specification](https://agentskills.io/specification).

| Agent | Project | Every project |
| --- | --- | --- |
| Cursor | `.agents/skills/` or `.cursor/skills/` | `~/.agents/skills/` or `~/.cursor/skills/` |
| Claude Code | `.claude/skills/` | `~/.claude/skills/` |
| Codex | `.agents/skills/` | `~/.agents/skills/` |

Cursor also loads Claude and Codex skill folders. Codex documents these paths ([Build skills](https://developers.openai.com/codex/skills)); Cursor documents both of its paths ([Agent Skills](https://cursor.com/docs/skills)).

## Install the Claude Code plugin

Claude Code, from a shell:

```bash
claude plugin marketplace add Intelligent-Objects/agent-skills
claude plugin install intelligent-objects-agent-skills@intelligent-objects
```

Update that plugin:

```bash
claude plugin update intelligent-objects-agent-skills@intelligent-objects
```

The marketplace name and the plugin name come from [`.claude-plugin/marketplace.json`](.claude-plugin/marketplace.json) and [`.claude-plugin/plugin.json`](.claude-plugin/plugin.json). Cursor's manifest is [`.cursor-plugin/plugin.json`](.cursor-plugin/plugin.json), with [`.cursor-plugin/marketplace.json`](.cursor-plugin/marketplace.json) beside it. Codex keeps a compatibility manifest at [`.codex-plugin/plugin.json`](.codex-plugin/plugin.json). The portable manifest is [`plugin.json`](plugin.json) at the repository root ([package your plugin](https://developers.openai.com/plugins/build/plugins)).

The `.cursor-plugin/` files are for the Cursor marketplace and team import only, and `.codex-plugin/plugin.json` is for Codex marketplace listing and team import. A Cursor user on their own installs with the skills CLI, or by copying the folder in [Where a copy goes](#where-a-copy-goes).

## Examples

The card above and the replies in this section are examples.

| You say | Skill that fires | What you get |
| --- | --- | --- |
| How did the job go? | `reply-style` | The result on the first line, then one fact per line |
| Why did the build fail? | `reply-style` | The cause first, then the evidence, then one question |
| Should we ship this? | `reply-style` | Yes or no in the opening line |

### Status update

Example reply.

#### Before

> I looked through the notes, and I can confirm the job finished cleanly, so there is nothing else to do unless you want a walkthrough.

#### After

**The job finished cleanly.**

- ✅ Nothing is waiting
- 📋 The notes are in the summary

Want a walkthrough?

The other replies are in [`skills/reply-style/examples.md`](skills/reply-style/examples.md).

## The rules

- Open with the answer. Bold that line only when more follows.
- One idea per line.
- One meaningful emoji at the start of a line, and only when the words still make sense without it. Never on errors or failures. Those stay plain, or use ❌ or ⚠️ alone.
- One question, at the end, or none.
- Spoken replies stay plain.

The full instructions are in [`skills/reply-style/SKILL.md`](skills/reply-style/SKILL.md).

## Skills

| Skill | What it does | Install |
| --- | --- | --- |
| [reply-style](skills/reply-style/) | Answer first, one idea per line, one question at the end. Use for chat replies and agent summaries. | `npx skills add Intelligent-Objects/agent-skills --skill reply-style` |

## Contributing

See [`CONTRIBUTING.md`](CONTRIBUTING.md), [`CODE_OF_CONDUCT.md`](CODE_OF_CONDUCT.md), and [`SECURITY.md`](SECURITY.md). Pull requests run the public guardrail, the skill frontmatter check, the manifest check, and a Markdown lint.

## License and trademarks

Skills and code are under the MIT license. See [`LICENSE`](LICENSE) and [`NOTICE`](NOTICE).

The Intelligent Objects name and the logos under [`assets/`](assets/) are trademarks of Intelligent Objects. The MIT license does not grant trademark rights.

This project is not affiliated with Cursor, Anthropic, or OpenAI.

Built by [Intelligent Objects](https://github.com/Intelligent-Objects).
