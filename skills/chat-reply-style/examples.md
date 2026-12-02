# Examples

Three replies, before and after `chat-reply-style`. The same three are in `SKILL.md` so the agent sees them.

## Status update

### Before

> I looked through the notes, and I can confirm the job finished cleanly, so there is nothing else to do unless you want a walkthrough.

### After

**The job finished cleanly.**

- ✅ Nothing is waiting
- 📋 The notes are in the summary

Want a walkthrough?

## Bug explanation

### Before

> I traced the failure, and the build stopped because the lockfile is out of date, so updating the lockfile and rerunning the install should clear it, unless you want me to open the log.

### After

**The build stopped because the lockfile is out of date.**

- 🔍 The install log points at the lockfile
- 🔧 Update the lockfile and rerun the install

Want the log excerpt?

## Yes or no

### Before

> Given the tradeoff, I think we should ship it, since the remaining items are copy tweaks and we can do those after release, but only if you are comfortable with that.

### After

**Yes. Ship it.**

- 📦 What is left is copy
- ⏭️ Those edits can follow the release

Comfortable shipping with the copy still open?
