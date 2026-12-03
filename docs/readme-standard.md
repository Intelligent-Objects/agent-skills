# README header

Public Intelligent Objects READMEs open the same way.

1. A centered mark. 64px on the repository README, 40px on a skill README.
2. A centered title. The repository title on the root README. The skill name on a skill README.
3. One tagline. Name the skill and the promise in that line, so a hero that says "Answer first." and a skill named `chat-reply-style` read as one story.
4. The hero image, then the badges. A skill README skips the hero.
5. The rest of the page.

## Mark files

Light mode uses [`assets/readme/io-mark-on-light.svg`](../assets/readme/io-mark-on-light.svg) (teal). Dark mode uses [`assets/readme/io-mark-on-dark.svg`](../assets/readme/io-mark-on-dark.svg) (white). Pick them with `<picture>` and `prefers-color-scheme`.

```html
<picture>
  <source media="(prefers-color-scheme: dark)" srcset="assets/readme/io-mark-on-dark.svg">
  <img alt="Intelligent Objects" src="assets/readme/io-mark-on-light.svg" width="64" height="64">
</picture>
```

The header mark is the logo. The title is text, not a second wordmark image. The hero already contains the mark, so do not put a wordmark lockup above it.

## Do not use the artboard files here

The SVGs directly under `assets/` include a black rectangle. They are for slides and social cards. Do not edit those files. The header marks copy the same paths and the same teal (`#00cfc8`) and white fills, with the rectangle removed.
