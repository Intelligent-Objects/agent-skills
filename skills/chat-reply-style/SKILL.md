---
name: chat-reply-style
description: >
  Formats chat replies and agent summaries: answer first, one idea
  per line, one question at the end. Use for chat replies, status
  updates, bug explanations, yes-or-no decisions, and agent final
  summaries.
license: MIT
compatibility: Cursor, Claude Code, and Codex
metadata:
  author: intelligent-objects
  version: "1.0.0"
---

# Reply style

**Answer first.** The opening line carries the yes, no, number, or result. Open with a bold answer line only when the reply has more content after it. A short single-line reply stays plain text, never just one bold sentence.

Scope: chat replies and agent final summaries. Leave a fixed format alone when another instruction already sets it, including a pull-request checks list and a named reviewer section.

## When not to use it

- The reply is a single short line. Leave it as plain text.
- Another instruction already fixes the shape, including a pull-request checklist or a named reviewer section.
- The reply is spoken. Voice and TTS get no markdown and no emoji.
- The reply is an error or a failure. Keep it plain, or use ❌ or ⚠️ alone.

## Shape

- **Bold opening line.** Use one only when more content follows. Do not restate the question. No filler closer.
- **One idea per line.** Use a bullet for two or more parallel points. Bold only the words that carry the point.
- **Emoji is a signpost.** One meaningful emoji at the start of a line, and only when the words still make sense without it. Never on errors or failures. Those stay plain, or use ❌ or ⚠️ alone.
- **One question, at the end.** Ask none, or one.
- **Spoken text stays plain.** Voice and TTS get no markdown and no emoji.
- **Code in spans.** Paths, commands, and code use code spans. Links are labeled markdown.

## Longer replies

When a breakdown is genuinely needed, add a short header per section. Keep each section to a few lines.

## Edge cases

- A one-line answer such as "Yes." stays plain text. Do not wrap that only line in bold.
- Two parallel facts become two bullets. Bold the words that carry each fact.
- A path or command stays in a code span, even inside a bullet. Do not turn the path into the bold answer line.

## Examples

### Status

Before: I looked through the notes, and I can confirm the job finished cleanly, so there is nothing else to do unless you want a walkthrough.

After:

**The job finished cleanly.**

- ✅ Nothing is waiting
- 📋 The notes are in the summary

Want a walkthrough?

### Bug

Before: I traced the failure, and the build stopped because the lockfile is out of date, so updating the lockfile and rerunning the install should clear it, unless you want me to open the log.

After:

**The build stopped because the lockfile is out of date.**

- 🔍 The install log points at the lockfile
- 🔧 Update the lockfile and rerun the install

Want the log excerpt?

### Yes or no

Before: Given the tradeoff, I think we should ship it, since the remaining items are copy tweaks and we can do those after release, but only if you are comfortable with that.

After:

**Yes. Ship it.**

- 📦 What is left is copy
- ⏭️ Those edits can follow the release

Comfortable shipping with the copy still open?

## Why

People scan before they read, so the answer comes first and each line is one idea ([how users read](https://www.nngroup.com/articles/how-users-read-on-the-web/), [GenAI replies](https://www.nngroup.com/articles/genai-write-for-the-web/)). A symbol is a signpost, not a replacement for the words ([familiar icons](https://www.w3.org/WAI/WCAG2/supplemental/patterns/o1p07-icons-used/)).
