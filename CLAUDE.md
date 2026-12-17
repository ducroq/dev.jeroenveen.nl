---
stack: Astro 5, TypeScript (strict), CSS custom properties, GitHub Actions
status: Production (live at https://dev.jeroenveen.nl)
repo: github.com/ducroq/dev.jeroenveen.nl
framework: agent-ready-projects v1.57.0
---

# dev.jeroenveen.nl

Personal portfolio site for Jeroen Veen (Research & Engineering). Astro static site with a homepage (projects, writing, background) and a `/writing/` section for articles. Dark theme with amber accent. Deployed to GitHub Pages (auto-rebuilds on push to `main`).

## Before You Start

| When | Read |
|------|------|
| Picking up where the last session left off | `MEMORY.md` (repo root): current state, open handoff, decisions. Nothing loads it on its own; this row is what does. Read the index, not every topic file it lists. |
| Starting any session (framework drift) | Compare the `framework: agent-ready-projects vX.Y.Z` line in this file's header against `~/repos/agent-ready-projects/CHANGELOG.md` (local clone) or https://github.com/ducroq/agent-ready-projects/blob/master/CHANGELOG.md. If the project is behind, briefly surface the drift before starting work; `/update-drift` does the triage. Don't auto-update: adopting changes is the engineer's call. |
| Adding or editing a project card | `docs/workflows/adding-a-project-card.md`: the `projects` array shape (`src/pages/index.astro`) and screenshot conventions |
| Drafting in Jeroen's voice (articles, LinkedIn comments, replies, posts) | `docs/writing-guide.md`: voice, audience, LinkedIn packaging, em-dash rule, what to avoid. Applies to anything published under his name, not only `/writing/` articles |
| Defining or auditing a term Jeroen uses (coined frames like validation, AE, ground truth; or field vocabulary like agent, workflow, evaluator-optimizer, HITL, grounding) | `docs/glossary.md`: working definitions, drift notes, AE-frame relevance |
| Continuing a parked draft | `drafts/<slug>.md`: articles in progress live here until they ship |
| Reviewing past LinkedIn comments or external replies | `memory/external-comments.md`: log of posted reactions and publish events with framing notes, URLs, and reception history |
| Continuing or referencing a previously posted LinkedIn cross-post | `memory/posted-linkedin/<slug>.md`: full text of posted Pulse articles + short feed posts. Reuse as templates for new cross-posts. Records exist for `ese-bot-eu-sovereign-rag`, `the-work-is-splitting`, `senior-developers-trust-ai-less`, `the-model-is-not-the-grader`, `verification-is-a-workflow-problem`, `ai-review-is-plausibility-review` (6 as of 2026-06-08) |
| Filing or recalling an external post / talk / paper for later reference | `memory/external-references.md`: observed-but-not-engaged-with material (foils, vocabulary, citation candidates) |
| Adding an article | `docs/workflows/adding-an-article.md`: full publishing workflow including draft, verification record, page file, registry, cover image, references, and LinkedIn cross-post |
| Verifying claims in an article (draft or published) | `docs/verification/<slug>.md`: per-article anti-hallucination record. Apply Step 0 + Steps 4–6 of the [agent-ready-papers](file:///home/jeroen/repos/agent-ready-papers/templates/anti-hallucination.md) checklist for every load-bearing statistic, named study, or coined attribution before publish. Trace each number to primary source, not to an intermediate ANALYSIS file. Confidence tier maps to article language per `docs/writing-guide.md` Section 7. |
| Generating a social/cover image for an article | `scripts/gen-social-image.py` (typographic title-card, the default). Outputs 1200×630 PNG to `public/social/<slug>.png` and doubles as the LinkedIn Pulse cover. For articles with a strong central figure, the **diagram-as-cover** variant is also valid: derive a bolder thumbnail-legible variant of the canonical SVG and compose it onto a 1200×630 canvas. Working example: `scripts/gen-model-not-grader-cover.py`. See step 7 of `docs/workflows/adding-an-article.md`. |
| Generating an in-article diagram or figure | `scripts/gen-<slug>-diagram.py` (sketch register: jittered SVG paths, mono lowercase labels) or `scripts/gen-<slug>-figure.py` (Tufte typographic: numbers + citation, no shapes). Output to `public/diagrams/<slug>.svg`. Keep the two registers distinct and do not mix them in one figure. Audit every figure against `docs/writing-guide.md` Section 6, "Figures". |
| Changing layout, SEO, or meta tags | `src/layouts/Layout.astro`: head, OG tags, structured data |
| Changing design tokens or global styles | `src/styles/global.css`: all CSS custom properties live here |
| Stuck or debugging something weird | `memory/gotcha-log.md`: problem-fix archive. Log a fix when you find it, not at session end. |
| Recording a provisional editorial position to revisit later | `memory/hypothesis-log.md`: Position / Alternative / Method / Revisit trigger / Review by. For bets whose evidence lives in the future — post-publish reception checks, frame-landing bets, reframe outcomes. Different from gotchas (problems solved) and commit-message decisions (decisions made). |
| Reviewing copy, design, or SEO concerns | `.claude/agents/`: three review docs from previous audit sessions |
| Checking whether this file's or `MEMORY.md`'s state claims are still true | `sh scripts/verify-state.sh` (no args = all 8 checks). Each `<!-- verify: -->` annotation in `MEMORY.md` names the check that backs it. Most expected values are read from the claim, so correcting a document does not read as a failure. |
| **Before committing** | `/review-changes`: diff-driven review, depth set by `.claude/review-profile.md`. Articles also go through steps 3 and 10 of `docs/workflows/adding-an-article.md`. |
| A task is done, before clearing the context | `/savepoint`: reads the `## Savepoint` block below. |
| Ending a session | `/curate`: gotcha-log promotion, freshness check, overdue hypotheses, size budget. Where the skill says `memory/MEMORY.md` <!-- placeholder --> or `memory/*.md`, also pass the root `MEMORY.md`: that is the index here. |
| Periodic: monthly, and after restructuring | `/audit-context`: structural health across the layers. The index is the root `MEMORY.md`, not `memory/MEMORY.md` <!-- placeholder -->. |

## Hard Constraints

- **Lead with the point; no narrative in new entries here.** Each is a fact or a rule in a line or two. It is loaded every session; history goes in git or `memory/`.
- Minimal client-side JS is fine (e.g., card filtering, theme toggle) but avoid heavy frameworks. Keep the site fast and lightweight.
- All styling uses CSS custom properties defined in `global.css`. Do not introduce Tailwind, Sass, or CSS modules.
- The `CNAME` file must stay as `dev.jeroenveen.nl`. GitHub Pages serves the site on that domain.
- `.github/workflows/deploy.yml` is the live deploy: every push to `main` builds and publishes to GitHub Pages. Do not remove or disable it.
- Keep the site accessible: skip-nav link, `aria-label` on external links, `:focus-visible` styles, semantic HTML
- **LinkedIn drafts are SSoT here**, not in `work-income`. Two patterns:
  - **General LinkedIn drafts** (ideas backlog, replies, standalone posts): `drafts/linkedin-post-<topic>-unpublished.md`. Drop `-unpublished` once posted, or log the publish in `memory/external-comments.md` and delete the draft.
  - **Article-specific cross-post drafts** (Pulse + short feed post tied to a `/writing/<slug>/` article): `drafts/<slug>-linkedin.md`. After posting, log URLs in `memory/external-comments.md` AND move the full text to `memory/posted-linkedin/<slug>.md`. See `docs/workflows/adding-an-article.md` for the lifecycle. Working examples: `ese-bot-eu-sovereign-rag`, `the-work-is-splitting`, `senior-developers-trust-ai-less`, `the-model-is-not-the-grader`, `verification-is-a-workflow-problem`, `ai-review-is-plausibility-review` (6 records as of 2026-06-08).

  Career strategy stays in `work-income/cv/`.

## Architecture

```
dev.jeroenveen.nl/
  src/
    layouts/Layout.astro            # HTML shell: head, meta, OG, structured data, fonts
    pages/index.astro               # Homepage: projects array + hero + grid + bio + footer
    pages/writing/index.astro       # Writing index: lists articles from src/data/writing.ts
    pages/writing/<slug>.astro      # Individual articles (one .astro file per article)
    data/writing.ts                 # Article metadata: slug, title, date, excerpt, readTime
    styles/global.css               # Design tokens, reset, typography, scrollbar
  docs/
    writing-guide.md                # Voice, audience, LinkedIn packaging, read before drafting
    glossary.md                     # Working definitions for terms Jeroen uses (validation, AE, ground truth, …)
    verification/<slug>.md          # Per-article anti-hallucination audit (Step 0 + Steps 4–6, confidence tiers, Sources block)
    workflows/                      # Numbered workflow steps for adding cards / articles, loaded on demand
  drafts/
    <slug>.md                       # Article drafts in progress (cold-re-read parking spot)
    <slug>-linkedin.md              # Article-specific LinkedIn cross-post drafts; moved to memory/posted-linkedin/ after publish
    linkedin-post-<topic>-unpublished.md  # General LinkedIn drafts (ideas, replies, standalone posts) — SSoT, not in work-income
  memory/
    external-comments.md            # Publish events + reply log: URLs, reception, reusable phrasings
    external-references.md          # Observed-but-not-engaged-with external content
    gotcha-log.md                   # Problem-fix archive; reviewed at end of session
    hypothesis-log.md               # Provisional editorial positions whose evidence lives in the future
    posted-linkedin/<slug>.md       # Full text of posted LinkedIn cross-posts (Pulse body + short feed post), for template reuse
    visual-references/              # Local reference images (gitignored; allowlist exception for files the diagram scripts reference)
  public/
    CNAME                           # GitHub Pages custom domain
    robots.txt                      # Crawl rules + sitemap pointer
    site.webmanifest                # PWA manifest (name, colors)
    screenshots/                    # Project card screenshot images (PNG, 2x retina)
    social/                         # Article cover / OG images (1200×630 PNG, generated)
    diagrams/                       # In-article SVG diagrams and figures (generated)
  scripts/
    verify-state.sh                 # Checks MEMORY.md/CLAUDE.md state claims against the repo (8 checks)
    gen-social-image.py             # Generates the typographic cover image for an article (default)
    gen-<slug>-cover.py             # Per-article diagram-as-cover script (variant; see gen-model-not-grader-cover.py)
    gen-<slug>-diagram.py           # Per-article sketch generators (jittered SVG paths)
    gen-<slug>-figure.py            # Per-article Tufte-style typographic figure generators
  .github/workflows/
    deploy.yml                      # Live deploy: builds and publishes to GitHub Pages
  .claude/agents/                   # Three review agents (copy, design, SEO)
  .claude/review-profile.md         # Risk tiers and guarantees for /review-changes
  MEMORY.md                         # Memory index: current state, handoff, decisions
  astro.config.mjs                  # Site URL + sitemap integration
  package.json                      # Dependencies (astro, @astrojs/sitemap) and scripts
```

The homepage is one page driven by the `projects` array in `index.astro`. Each object has `title`, `desc`, `tags`, `link`, `linkLabel`, `accent` color, and optional `img` (screenshot path). Cards render in a responsive CSS grid with optional 16:9 screenshot thumbnails.

The `/writing/` section is a list-plus-detail pattern: `src/data/writing.ts` is the registry; `src/pages/writing/index.astro` lists from it; each article is its own `.astro` file under `src/pages/writing/`.

## How to Work Here

```bash
# Install dependencies
npm install

# Run local dev server (hot reload)
npm run dev

# Production build (outputs to dist/)
npm run build

# Preview production build locally
npm run preview
```

Deployment is automatic: push to `main` runs `.github/workflows/deploy.yml`, which builds and publishes to GitHub Pages. A failed build blocks the deploy; nothing else does. Check with `gh run list --limit 3`.

## Commit Conventions

Conventional-style with `feat:`, `fix:`, etc. Imperative mood. See git log for examples.

## Savepoint

- Handoff: MEMORY.md § Next session (cap 2500 bytes)
- Handoff lives in: this repo's git
- Commit route: direct (commit only; a push to `main` deploys the site, so the engineer decides. Until pushed, the handoff is on this machine only: say so in the report)
- Blocking checks: none
- Preserve: none
- Mandatory steps:
  - `sh scripts/verify-state.sh` exits 0 (2 means a check could not run, such as the build without `node_modules`)
