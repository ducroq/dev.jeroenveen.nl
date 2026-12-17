# Memory

Last audit: 2026-12-17 (defects)

<!-- Index only: read in full every session, through the first row of the table in
     CLAUDE.md. Facts and pointers, a line or two each. History goes in git or
     memory/archive/, lessons in memory/gotcha-log.md or docs/writing-guide.md.
     Never in ~/.claude auto-memory: it does not travel between machines.
     Replace a stale line, do not add a correction beside it. -->

## Next session

**"continue" means: the vmodel.eu LinkedIn launch**, agreed 2026-12-17, to post in the second week of January 2027.
1. Draft `drafts/linkedin-post-vmodel-unpublished.md` <!-- placeholder --> for students and teachers. Lead with something to keep: how to write a testable requirement (a weak one, the fixed one, the fill-in template at https://vmodel.eu/spec-template.md). The tool comes second. A university or school email works directly; anyone else asks for access through the contact form and the owner adds them by hand. Model: `memory/archive/dsp-workshop-launch-post.md`. Read `~/repos/voice/house.md` first.
2. Ask the owner for the name before anything is shared (vmodel.eu issue #122): LinkedIn caches the preview image by URL. The image (`site/og-image.png` there) was added 2026-12-17.
3. When posting, add a bet on the reception to `memory/hypothesis-log.md`.

Do not claim score accuracy: the reference grades are not from teachers (vmodel.eu issue #162). Work on the tool itself goes in `~/repos/veen-systems/vmodel.eu`, which has its own handoff.

Articles: the owner is not sure about writing these now. Do not propose or draft one unless asked.

Parked, for if that changes:
- `drafts/grounding-is-not-ground-truth.md`: full draft, not read by the owner. What is open stands in its verification record.
- `drafts/cross-model-review.md`: rests on one review of one article. Needs a milder title and claims: jurors from different vendors share errors too (EXP-207 in llm-distillery). The planned test (EXP-001 in agent-ready-papers) never ran.
- `drafts/claim-verification-is-now-a-product.md`: dated. Fieldwork was August to September 2025. LeapSpace now lists a Writing Coach, which touches its main contrast: check what it does. Name the writing-side tools that exist, and give the 39% unreliable beside the 22%.

Blocked: `drafts/few-findings-is-not-a-good-sign.md`. Its main claim compares against labels that turned out to be rule-generated, not human (vmodel.eu issue #162). It needs teacher grades; re-running the measurement (E5) will not settle it.

## Current State

- Site live at https://dev.jeroenveen.nl, hosted on GitHub Pages, deployed by `.github/workflows/deploy.yml` on push to `main`. <!-- verify: sh scripts/verify-state.sh hosting -->
- **9 projects** in the `projects` array, the first 4 visible: `VISIBLE_PROJECT_COUNT = 4` in `src/pages/index.astro`. Order: DSP Workshop, Augur, ese-bot, ovr.news. <!-- verify: sh scripts/verify-state.sh projects visible_projects -->
- The homepage hero is commented out on purpose; the source is intact.
- The homepage shows the 2 most recent articles from `src/data/writing.ts`. <!-- verify: sh scripts/verify-state.sh articles -->
- V&V arc: posts 1 (`the-work-is-splitting`) and 2 (`senior-developers-trust-ai-less`) are out. Post 3 must be a methods piece from own work. `who-runs-the-drc` was pulled and `ai-productivity-software-bias` shelved: neither closes the arc.
- Standalone LinkedIn draft, ready to post: `drafts/linkedin-post-better-hallucination-prompt-unpublished.md`.
- No test suite: a clean build is the gate. <!-- verify: sh scripts/verify-state.sh build -->

## Active Decisions

- **Large read surface means prune, thin, mechanize, retire** (owner, 2026-12-17). Every session close makes the files read at session start smaller, or at least not larger.
- **Projects stay first on the homepage, not AE** (owner, 2026-12-17: not yet). Ask again 2027-02-18.
- **Drip-feed publishing**: one project or article at a time; each LinkedIn post points to one thing.
- **Write for the audience you know, do not forecast reach from it.** The DSP launch reached 65,264 people, mostly outside the following, and was saved more than liked. For a new piece, ask first whether someone would save it. Numbers: `memory/external-comments.md`, 2026-08-27.
- **Institution names differ by repo, on purpose** (owner, 2026-08-29). The dsp-workshop site names none; this site names the employer as career history. Do not reconcile them.
- **Do not quote dsp-workshop's build-provenance tiers in external copy.** They describe evidence on a page and read as a verdict on a career.
- Articles are plain `.astro` pages. The old plan to move to content collections above about 3 articles was not carried out at 7; reopen it only if the pages become a burden. JetBrains Mono for headings, system-ui for body. Card accents come from `--card-accent`, set inline.
- The global `p { max-width: 65ch }` is overridden by `.bio p` and `.article-body p`, on purpose.

## Framework decisions (agent-ready-projects)

Declined at v1.57.0 (2026-12-17), so the next drift check does not re-derive it:

- **Work-item files** (v1.11.0): `drafts/<slug>.md` and this file already track multi-session work.
- **Verification hooks** (v1.14.0): a build after every edit was judged not worth it.
- **Cheaper HIGH review tier** (v1.45.1): upstream says its evidence does not support switching.
- `/release` does not apply: no versions, a push to `main` deploys.
- `CLAUDE.md` has no Key Paths section: its Architecture section and first table cover it.
