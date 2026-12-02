---
name: next-intl-add-language
description: 'Adds a new language to a Next.js app that uses next-intl: translates every entry in messages/en.json, registers the locale in src/i18n/routing.ts and src/middleware.ts, and adds it to the language toggle component. Use when the user says ''add Spanish to our next-intl app'' or ''add a new locale''.'
license: MIT
---

## When to use

- Adding a locale to a Next.js project that uses next-intl routing and middleware
- Translating messages/en.json into a new language for the UI
- Wiring a new language into the language-toggle component

This is a guide to add a new language to a Next.js project using next-intl for internationalization,

- For i18n, the application uses next-intl.
- All translations are in the directory `./messages`.
- The UI component is `src/components/language-toggle.tsx`.
- Routing and middleware configuration are handled in:
  - `src/i18n/routing.ts`
  - `src/middleware.ts`

When adding a new language:

- Translate all the content of `en.json` to the new language. The goal is to have all the JSON entries in the new language for a complete translation.
- Add the path in `routing.ts` and `middleware.ts`.
- Add the language to `language-toggle.tsx`.

---

**Copyright © 2026 JulieMango.** This remade version (normalised frontmatter, improved description, "When to use" guidance) is © JulieMango. The underlying skill is © its original authors, from [github/awesome-copilot](https://github.com/github/awesome-copilot) (commit `3e66ff32306a`), licensed under **MIT**. The original licence text is in `LICENSES/github__awesome-copilot.txt`. Original notices are retained; see `ATTRIBUTIONS.md`.
