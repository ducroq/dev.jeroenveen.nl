# Review profile: dev.jeroenveen.nl

Read by the user-global `review-changes` skill at Step 1. This is the project half of that skill,
written 2026-12-17 against the agent-ready-projects template `templates/review-profile.md` at v1.57.0.
The skill stops if this file is absent.

## Risk tiers

A push to `main` deploys the live site through `.github/workflows/deploy.yml`. A failed build stops it; nothing
else does. The GitHub repo is public, so a push also publishes `memory/**` and `drafts/**`.

| Tier | File patterns | Depth |
|------|---------------|-------|
| **HIGH** | `.gitignore`, `CNAME`, `public/CNAME`, `public/robots.txt`, `astro.config.mjs`, `package.json`, `package-lock.json`, `tsconfig.json`, `scripts/**`, `.github/**`, `.claude/**`, `src/layouts/Layout.astro`, `memory/visual-references/**` | Full battery (3-4 lenses) |
| **MEDIUM** | `src/**`, `public/**`, `docs/**`, `CLAUDE.md` | Two lenses (adversarial + doc-accuracy) |
| **LOW** | `MEMORY.md`, `memory/**`, `drafts/**` | One lens (adversarial) |

`**` crosses directory levels. The most specific matching pattern wins; otherwise take the highest tier.

## Guarantee surfaces

Every path here sits in the HIGH row above.

- `CNAME`, `public/CNAME`: the content stays exactly `dev.jeroenveen.nl`.
- `.github/workflows/deploy.yml`: a push to `main` builds the site and publishes it to GitHub Pages.
- `.gitignore`, `memory/visual-references/**`: `local/`, `.env*` and third-party images stay out of git. Two
  named drafts in `memory/visual-references/` are tracked on purpose.
- `astro.config.mjs`, `src/layouts/Layout.astro`, `public/robots.txt`: the site URL stays `https://dev.jeroenveen.nl`. All three
  hard-code it; change all or none.
- `scripts/verify-state.sh`: exits 1 when a claim is wrong or its input is missing, 2 when a check could not
  run. Overdue hypotheses are reported and do not fail it.

## Test baseline

```bash
sh scripts/verify-state.sh    # 2026-12-17: 8 checks, 8 passed, including a clean astro build
```

There is no test suite. `CANNOT VERIFY` (exit 2) on the build means `node_modules` is missing: run `npm install`.

## Always-full-depth carve-outs (project additions)

- `VISIBLE_PROJECT_COUNT` in `src/pages/index.astro`: one digit publishes or hides a project card.

## Project additions to the shipped lens prompts

- **adversarial**: the repo is public, so look for private data in any file. `CLAUDE.md` and `MEMORY.md` state
  counts; check any the change touches against disk. Check the change against the Hard Constraints in `CLAUDE.md`. For published prose, check
  `docs/writing-guide.md` Sections 5 and 6: no named colleague's anecdote, no em-dashes, no institutional jargon.
- **doc-accuracy**: a number or named source in an article must match `docs/verification/<slug>.md`.

## Project procedure kept with the profile

A new or rewritten article also needs its verification record and the cross-model pass, steps 3 and 10
of `docs/workflows/adding-an-article.md`. This skill does not replace them.
