# Memory

Last audit: never

<!-- NOT loaded automatically. The "Picking up where the last session left off" row
     in CLAUDE.md is what brings this file into a session; keep that row.
     Claude Code auto-loads a different MEMORY.md, the user-level one under
     ~/.claude/projects/. That one does not travel between machines, so lessons go
     in this repo, never there.

     Keep it lean: it is read in full. Deep knowledge goes in topic files.
     At session end /curate promotes gotchas, retires stale entries and updates
     Current State. Prune as much as you add. -->

## Next session

- Two hypotheses are past their Review by date in `memory/hypothesis-log.md`: 2026-06-22 (dormant, waits for a LinkedIn export only the owner can pull) and 2026-09-10 (half-resolved, waits for the comment authors to be classified by hand).
- `/audit-context` has not been run on this repo yet.
- `drafts/adaptive-curate.md` uses the supposed Netlify migration as its anchor example. The site is on GitHub Pages, so that example is false: replace it before the draft goes further. Three other drafts say "ship via Netlify".

## Topic Files

| File | When to load | Key insight |
|------|-------------|-------------|
| `memory/gotcha-log.md` | Stuck or debugging | Problem-fix archive |
| `memory/hypothesis-log.md` | Recording a provisional editorial position to revisit later (post-publish reception checks, frame-landing bets, reframe outcomes) | Position / Alternative / Method / Revisit trigger / Review by. New 2026-05-18 per agent-ready-projects v1.10.0. |
| `docs/writing-guide.md` | Drafting / reviewing / planning an article (or a LinkedIn cross-post of one) | Audience filtering, LinkedIn packaging, named-colleague rule, what to avoid |

## Current State

- Site live at https://dev.jeroenveen.nl, **hosted on GitHub Pages**, deployed by `.github/workflows/deploy.yml` on push to `main`. Until 2026-12-17 this file and `CLAUDE.md` said Netlify and called the workflow orphaned; the live server header, DNS and workflow runs say otherwise. <!-- verify: curl -sI -m 10 https://dev.jeroenveen.nl | grep -i "^server: GitHub.com" -->
- **9 projects** defined in the `projects` array, **first 4 publicly visible** via `VISIBLE_PROJECT_COUNT = 4` in `src/pages/index.astro` (drip-feed stance, 2026-04-21; count was 2 until at least 2026-08-26, and this row said so until 2026-08-27). Bump the constant to re-expose more. Order as of 2026-10-09: **DSP Workshop, Augur, ese-bot, ovr.news** (ovr.news exposed 2026-10-09, card corrected the same day); `agent-ready-papers` was demoted out of view on 2026-08-27 to make room and remains in the array. <!-- verify: sh scripts/verify-state.sh projects visible_projects -->
- **Hero section commented out** (JSX `{/* ... */}` wrapper). Source intact for restore.
- **New /writing section** (2026-04-21): index at `src/pages/writing/index.astro`, per-article pages, shared metadata in `src/data/writing.ts`. First article: "A small GDPR-safe chatbot" at `/writing/ese-bot-eu-sovereign-rag/`.
- Homepage Writing section shows the 2 most recent articles between Projects and Background.
- **Background section rewritten** 2026-04-21 — real positioning (physics + signals + AI), concrete examples (Parkinson's ESP32 / Augur / ESE Bot / vmodel.eu), soft freelance availability.
- **Project-local writing guide added** 2026-04-28 (`docs/writing-guide.md`). Captures lessons from the ESE Bot LinkedIn post-mortem (audience filtering, packaging), the named-colleague rule, and the no-em-dashes voice preference. CLAUDE.md "Before You Start" + "Adding an Article" point to it. Replaces two short-lived auto-memory feedback files (now removed; canonical content lives in the guide).
- **WHY / V&V arc, 2 of 3 published; post 3 reset** (state as of 2026-05-18):
  - Post 1: `the-work-is-splitting` (published 2026-05-01). Validation as new structural problem.
  - Post 2: `senior-developers-trust-ai-less` (published 2026-05-12). Plausibility-vs-correctness from senior trust data.
  - Post 3: **still to come.** Will be grounded in own methods work (candidates: Reproduce-Don't-Assess, OPAL's layered verification, the assertion patterns used in practice). The article `who-runs-the-drc` was published 2026-05-18 as a candidate post 3 and pulled the same day after recognising it was AE-cross-domain work, not V&V arc closure. Post 2 promised the survey/research asymmetry in non-software domains; the pulled article delivered a platform-architecture comparison in non-software AI. Same domain, different topic. The pulled article may be recast later as the first of a sibling AE-cross-domain arc.
  - Both the shelved `drafts/ai-productivity-software-bias.md` (literature-bias frame) and the pulled `drafts/who-runs-the-drc.md` (cross-domain platform survey) are retained; neither is the V&V arc closer.
- **Verification record** for `who-runs-the-drc` retained at `docs/verification/who-runs-the-drc.md` as audit trail. Verification work itself was sound: 4/5 sources verified at primary; Adafruit upgraded SPECULATIVE → SUPPORTED after browser-fetch; cross-model review pass run (Haiku + Opus, disjoint coverage). The decision to pull was about arc-position, not verification.
- **Three new seed notes filed 2026-05-18** sketching follow-on pieces, all *Hold as seed*: `code-native-vs-agent-native.md` (load-bearing property = code-nativity), `validation-along-the-stack.md` (long view across SW/embedded/PCB/CAD), `where-value-is-migrating.md` (practitioner-convergence thesis; waits for one more source). Sequence: WHY arc → these.
- **New standalone LinkedIn draft, 2026-07-08**: `drafts/linkedin-post-better-hallucination-prompt-unpublished.md` ("You can't prompt your way out of hallucination"). Reply to the viral 7-rule "paste this and Claude stops lying" prompt (Harish Kumar) a colleague forwarded, who then asked for a better prompt. Spine: a prompt sets a prior, it cannot check anything. Payload is a shorter better prompt that asks for checkable work (source / DOI / provenance) over promised honesty. Sibling to the parked essay stub `drafts/the-spell-feeling-is-the-bug.md`. Not posted; when it ships, log in `external-comments.md` and consider a reception hypothesis then.
- **DSP Workshop launched 2026-08-27.** The site (`dsp-workshop.nl`, separate repo `veen-systems/dsp-workshop`) was already live but unannounced and mislinked. This session: card moved to first position and repointed from `ducroq.github.io/dsp-workshop` to `dsp-workshop.nl`, counts corrected (the card claimed 6 chapters / 15 topics / 114 exercises; verified figures are 12 / 34 / 115 plus 30 embedded pages), screenshot refreshed. Announced via a **standalone LinkedIn feed post** (not an article cross-post, so no `memory/posted-linkedin/` record): https://www.linkedin.com/posts/jeroen-veen-3244444_dsp-workshop-activity-7498650986190671872-ZjDt. Draft retained at `drafts/linkedin-post-dsp-workshop-launch.md`; publish logged in `memory/external-comments.md`; reception bet open in `memory/hypothesis-log.md` (review 2026-09-10).
- **Audience correction worth carrying (2026-08-26), REFINED by measurement 2026-08-29.** The 2026-08-26 read was that the LinkedIn following is **old DSP colleagues and former students**, not the AI/V&V audience the `/writing/` corpus is written for, and a draft aimed at the V&V following had to be scrapped. That was the right thing to *write for*. It was the wrong thing to predict distribution from: the launch post reached 65,264 members with **Greater Bengaluru the top location, ahead of Amsterdam**, 36% Entry / 28% Senior, and Higher Education + Research Services at 9% each. The post left the following entirely and travelled on topic. **Carry both halves**: write for the audience you know, do not forecast reach from it. `docs/writing-guide.md` Section 2 describes the *article* reader; it describes neither the feed audience nor who actually shows up.
- **DSP launch reception measured 2026-08-29** (2 days old, analytics export; full block in `memory/external-comments.md`). **90,201 impressions, 65,264 reached, 516 saves, 472 reactions, 29 reposts, 17 comments, 729 click-throughs, 400 followers gained.** 10.6x the previous outlier and 54-144x the V&V cross-post cluster. **The finding that should change decisions: saves exceeded reactions**, against 0-1 saves on every prior post. A durable artifact distributes by being *kept*; an argument distributes by being *agreed with*, and the V&V arc has been optimising the second signal on an audience that produced it once. Comments cleared the hypothesis threshold in absolute terms (17 vs a forecast of 8) and failed it per impression at 1.9 per 10k, the thinnest yield in the log -- reach was won by the artifact, not the prompt. The `memory/hypothesis-log.md` [2026-08-27] bet is **half-resolved**: thresholds cleared, but its reasoning (former students drawn out) is unsupported by the demographics and needs the comment authors classified by hand, which the export cannot do.
- **Institutional attribution now differs by repo, deliberately (owner decision 2026-08-29).** `dsp-workshop` names no institution anywhere reader-facing -- five references removed and `tests/verify_state.sh check_no_affiliation` enforces it -- so the affiliation stays negotiable rather than given away after a 65k-reach launch. Rationale in `dsp-workshop/memory/feedback_institutional_attribution.md`. **This site is the opposite and stays that way**: the homepage hero credential and bio name the employer as career history, which is load-bearing credibility for the reader `docs/writing-guide.md` Section 2 describes. **The inconsistency is intentional -- withholding a product credit is not the same act as deleting a CV.** Do not reconcile them.
- **Do not quote dsp-workshop's build-provenance tiers in external copy.** They describe what a given *page* carries as on-page evidence, not what has been built and measured over a career, and they read as the latter outside the repo. An early launch draft led with "zero have been built and measured on a bench", which was false about Jeroen. Detail in `memory/external-comments.md` under the 2026-08-27 publish entry.
- **vmodel.eu article in progress, blocked on evidence (2026-08-29).** Outline at `drafts/few-findings-is-not-a-good-sign.md`, verification record at `docs/verification/few-findings-is-not-a-good-sign.md`. Thesis: an LLM reviewer's finding count is not a quality signal, because a thin document gives the model less to criticise and produces the same output as a good one. Supporting numbers **verified against primary** (`vmodel.eu/calibration/results/incose_calibration.json`, n=186 confirmed): subjective-term detector 18/11/6/0/0% across scores 1-5, monotone; EARS conforming share 7.6% -> 26.9%; post-tuning findings **0.67 per report**, not the "~1" the intermediate claims. One claim **must not be used as written** -- "vague terms 52% vs 22%" omits score 5 rising back to 40%, which is selective-endpoint reporting in an article arguing against exactly that. **The spine is untraced**: the +/-1 adjustment failure lives in `held_out_pipeline.json` <!-- placeholder -->, which exists only on gpu-server, outside version control, from a 3-hour batch job. Get it into the repo whether or not the article ships.
- Three review agents in `.claude/agents/` (copy, design, SEO).
- **State claims in this file carry `<!-- verify: -->` annotations as of 2026-08-27**, run by `scripts/verify-state.sh` (ported from the dsp-workshop repo, `dsp-workshop/tests/verify_state.sh`). Before that this repo had none, which is how the project-count row above stayed wrong with nothing able to catch it. Run `sh scripts/verify-state.sh` to check them, except the hosting line, which has its own `curl` check. <!-- verify: sh scripts/verify-state.sh dead_refs gotcha_entries -->
- No test suite — static site, build success is the gate. <!-- verify: sh scripts/verify-state.sh build -->

## Recently Promoted

<!-- "if [situation], then [what to do] — promoted from gotcha-log YYYY-MM-DD" -->

- if drafting or reviewing an article (or its LinkedIn cross-post), then read `docs/writing-guide.md` first — promoted from this session's analytics-driven post-mortem (2026-04-28)
- if proposing an article anchored on a named colleague's anecdote, then substitute with own work or an aggregate pattern — see `docs/writing-guide.md` Section 5 (2026-04-28)
- if substituting a draft for an arc position, then audit against the arc's promised topic from prior posts' forward-looks before evaluating the draft on its own merits — see `docs/writing-guide.md` Section 9 and gotcha-log entry (2026-05-18)

## Key File Paths

<!-- Details that the Architecture tree in CLAUDE.md does not carry -->

- `docs/writing-guide.md`: project-local writing guide — read before drafting any article
- `src/pages/index.astro`: `projects` array (9 cards), `VISIBLE_PROJECT_COUNT` constant, hero block (currently JSX-commented), Writing section importing from `src/data/writing.ts`
- `src/data/writing.ts`: article metadata (slug, title, excerpt, date, readTime) shared between homepage and `/writing/` index
- `src/pages/writing/index.astro`: article listing page
- `src/pages/writing/ese-bot-eu-sovereign-rag.astro`: first article (2026-04-21)
- `src/styles/global.css` lines 9-25: CSS custom properties (design tokens, --text-dim bumped to #8585a0 for WCAG AA). Note: global `p { max-width: 65ch }` is overridden by `.bio p` (homepage) and `.article-body p` (article) to allow full-width prose where needed.
- `src/layouts/Layout.astro`: canonical, OG, Twitter cards, JSON-LD Person schema, manifest
- `astro.config.mjs`: site URL + @astrojs/sitemap integration
- `public/robots.txt`, `public/site.webmanifest`: crawl rules and PWA manifest
- `public/screenshots/`: project + article screenshots (PNG, 2x retina)
- `.github/workflows/deploy.yml`: the live deploy (GitHub Pages)

## Active Decisions

<!-- One-liners about recent architectural choices -->

- Single-page architecture chosen deliberately — no routing, no page transitions, just a fast portfolio (a /writing section was added 2026-04-21 but kept minimal — plain `.astro` pages, no content collections)
- JetBrains Mono loaded from Google Fonts for headings and mono elements; system-ui for body
- Per-card accent colors via CSS custom property `--card-accent` set inline
- **Drip-feed publishing** (2026-04-21): expose projects one at a time via `VISIBLE_PROJECT_COUNT`; each LinkedIn drop points to one piece at a time
- **Writing as `.astro` pages, not content collections** (2026-04-21): upgrade to Astro content collections when the article count exceeds ~3
- **Hosting: GitHub Pages** through the Actions workflow

## Framework decisions (agent-ready-projects)

Reviewed v1.10.1 to v1.57.0 on 2026-12-17. Declined, with the reason, so the next drift check does not re-derive it:

- **Work-item files** (v1.11.0): `drafts/<slug>.md` and Current State above already track multi-session work.
- **Verification hooks** (v1.14.0): `scripts/verify-state.sh` and the build are the only checks here; a build after every edit was judged not worth it.
- **Mechanized table in the gotcha log** (v1.41.0): nothing to put in it yet. Add it with the first review finding that becomes a check.
- **Cheaper HIGH review tier** (v1.45.1): upstream says its evidence does not support switching.

`CLAUDE.md` has no Key Paths section on purpose (removed 2026-12-17): the Architecture tree and the first table cover it.

`/release` does not apply: there are no versions, and a push to `main` deploys.
