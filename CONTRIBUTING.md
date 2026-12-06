# Contributing to Toolitykit

Thanks for helping. Contributions are welcome within reason.

# What we accept

- Bug fixes and technical corrections
- New tools that solve a real problem
- Typographical and visual fixes
- Well scoped, well reasoned improvements

# What we do not accept

- Code that needs a server to work. Toolitykit is local-only. Loading large files such as ML models or WASM binaries from trusted CDNs is the one exception.
- Dependencies, fonts, images or models under licenses that are not compatible with AGPL-3.0, or that forbid commercial use or changes. `npm run license-check` and `npm run asset-check` run in CI.

# Adding a tool

1. A component at `app/components/tools/<id>.gts`.
2. A metadata entry in `app/lib/tools.ts` with ID, name, description, Lucide icon name and href.
3. Styles in `app/styles/tools/_<id>.scss`, with `@use "tools/<id>"` in `app.scss`.
4. If you use a new icon, run `npm run gen-icons`.

# Conventions

- British spelling: "colour", "optimise", "centre", "grey".
- Tool IDs are kebab-case; class names are prefixed with `dt-`.
- Follow the existing design style.
- Colour tools read the preferred notation from the header selector and accept a colour via `?color=` (see `app/lib/colour-query.ts`).
- Tabs, not spaces. Run `npm run lint`.

# Finishing up

Run `npm test` before opening a pull request. By submitting a contribution you agree to license it under AGPL-3.0-or-later.
