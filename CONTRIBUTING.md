# Contributing

Thanks for improving these skills.

## Suggest a change

1. Open an issue describing the reply you want, or the skill you want to add.
2. Fork the repository and create a branch.
3. Put a new skill in `skills/<name>/` with `SKILL.md` and `README.md`.
4. The `name` in the frontmatter matches the folder: lowercase words separated by hyphens.
5. Add a row to the skills table in `README.md` and a line to `CHANGELOG.md`.
6. Open a pull request.

## What continuous integration runs

Pull requests and pushes to `main` run three checks:

- `scripts/check-public.sh` rejects email addresses, machine nicknames, hosted-backend names, and agent or ticket identifiers. `scripts/check-public.sh --self-test` checks that those rules fire.
- `scripts/check-frontmatter.sh` checks each skill against the [Agent Skills specification](https://agentskills.io/specification). It needs Python 3 and [PyYAML](https://pypi.org/project/PyYAML/).
- `npx markdownlint-cli2` lints Markdown.

A green run does not prove the tree is free of secrets. Read the diff before publishing.

## Brand assets

Files under `assets/` are trademarks of Intelligent Objects. Do not recolor or redraw the logos. See `NOTICE`.

## README header

A public README opens with the mark, the title, one tagline, then the hero and the badges. A skill README uses the same mark and skips the hero. The steps and the files are in [`docs/readme-standard.md`](docs/readme-standard.md).

This project is not affiliated with Cursor, Anthropic, or OpenAI.
