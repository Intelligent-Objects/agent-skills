# Contributing

Thanks for improving these skills.

## Suggest a change

1. Open an issue describing the reply you want, or the skill you want to add.
2. Fork the repository and create a branch.
3. Put a new skill in `skills/<name>/` with `SKILL.md` and `README.md`.
4. The `name` in the frontmatter matches the folder: lowercase words separated by hyphens.
5. Add a row to the skills table in `README.md` and a line to `CHANGELOG.md`.
6. Open a pull request.

PR titles and descriptions must not reference internal tickets or agent links.

## Code of conduct

This project uses [Contributor Covenant 2.1](CODE_OF_CONDUCT.md). Report conduct issues to the contact in that file.

## Security

Report a vulnerability through a [private security advisory](https://github.com/Intelligent-Objects/agent-skills/security/advisories/new). See [`SECURITY.md`](SECURITY.md). Supported versions and the response time are in that file.

## What continuous integration runs

Pull requests and pushes to `main` run these commands from the repository root:

```bash
bash scripts/check-public.sh
bash scripts/check-public.sh --self-test
bash scripts/check-frontmatter.sh
bash scripts/check-manifests.sh
npx --yes markdownlint-cli2@0.17.2 "**/*.md"
```

- `scripts/check-public.sh` rejects email addresses, machine nicknames, hosted-backend names, and agent or ticket identifiers. The self-test checks that those rules fire. The published conduct contact is the one address that check allows.
- `scripts/check-frontmatter.sh` checks each skill against the [Agent Skills specification](https://agentskills.io/specification). It needs Python 3 and [PyYAML](https://pypi.org/project/PyYAML/).
- `scripts/check-manifests.sh` checks that `name`, `version`, `description`, and `license` match in `plugin.json`, `.claude-plugin/plugin.json`, `.cursor-plugin/plugin.json`, and `.codex-plugin/plugin.json`, and that each skill's `metadata.version` matches that version. It needs Python 3.
- `markdownlint-cli2` lints Markdown.

A green run does not prove the tree is free of secrets. Read the diff before merging.

## Release

Bump `version` to the same value in these five places. `scripts/check-manifests.sh` fails when they disagree.

- `plugin.json`
- `.claude-plugin/plugin.json`
- `.cursor-plugin/plugin.json`
- `.codex-plugin/plugin.json`
- `metadata.version` in each `skills/*/SKILL.md`

Claude Code pins plugin users to the `version` in `.claude-plugin/plugin.json` until that string changes ([release a new version](https://code.claude.com/docs/en/plugins/host-marketplace)). Keep `version` out of `.claude-plugin/marketplace.json` and `.cursor-plugin/marketplace.json`. A second `version` on the Claude marketplace entry makes `claude plugin validate` warn, and the manifest value is the one that pins users.

Write the notes in `CHANGELOG.md` under `[Unreleased]`. When you release, move them under a heading for the new version, date that heading the day you tag, and tag the commit on `main` with the same version.

## Brand assets

Files under `assets/` are trademarks of Intelligent Objects. Do not recolor or redraw the logos. See `NOTICE`.

## README header

A public README opens with the hero image, then the badges. Do not put a logo or a heading above the hero. The steps are in [`docs/readme-standard.md`](docs/readme-standard.md).

This project is not affiliated with Cursor, Anthropic, or OpenAI.
