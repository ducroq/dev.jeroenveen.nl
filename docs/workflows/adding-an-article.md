# Adding an article

The publishing workflow for a `/writing/` article on `dev.jeroenveen.nl`.

## Steps

1. Read `docs/writing-guide.md` first: voice, audience, LinkedIn packaging, what to avoid.
2. Draft in `drafts/<slug>.md` first. Sit on it overnight. Cold re-read tomorrow. **Pick the slug with the project's pattern in mind:** the V&V arc uses sentence-form slugs mirroring the title (`verification-is-a-workflow-problem`, `the-model-is-not-the-grader`, `senior-developers-trust-ai-less`, `the-work-is-splitting`); artifact-form / juxtaposition slugs (`plausibility-vs-correctness`) break that pattern. A working argument-form title yields a working sentence-form slug. Get this right at draft time to avoid trailing rename debt across cross-references in sibling drafts.
3. **Build a verification record at `docs/verification/<slug>.md`** for every load-bearing statistic, named study, or coined attribution. Apply Step 0 + Steps 4–6 of the [agent-ready-papers](https://github.com/ducroq/agent-ready-papers/blob/master/templates/anti-hallucination.md) checklist; trace each number to primary source; map confidence tier to article language per `docs/writing-guide.md` Section 7. If a claim cannot be traced to primary source, weaken the language or drop the claim.

   **The decision to skip must be explicit, not silent.** If the article has no load-bearing external claims, record the skip in the draft's status header with a one-liner naming the reason (e.g. "Verification skipped: no load-bearing external claims"). The deliberate-skip decision is fine; the unrecorded skip is the failure mode (gotcha-log 2026-06-02). Step 11 (push) cannot proceed until either a verification record exists OR the draft's status header carries the skip reason.
4. Once approved, move the body into `src/pages/writing/<slug>.astro` (use the existing article as a template).
5. Register the article in `src/data/writing.ts` so it appears on `/writing/`.
6. **Add inline links + Sources block** per `docs/writing-guide.md` Section 7. Inline link on first mention of each cited source; Sources `<aside class="article-sources">` block at the end of the article body. Working examples: `src/pages/writing/the-work-is-splitting.astro`, `src/pages/writing/senior-developers-trust-ai-less.astro`.
7. Generate a cover image. Two patterns:
   - **Typographic title-card (default).** Edit the headline and slug constants in `scripts/gen-social-image.py`, then `python scripts/gen-social-image.py`. Output lands at `public/social/<slug>.png` and doubles as the LinkedIn Pulse cover. Pattern used by `the-work-is-splitting`, `senior-developers-trust-ai-less`.
   - **Diagram-as-cover (variant).** If the article has a strong central figure that does title-card duty by itself, use the diagram as the cover instead. Pattern: derive a thumbnail-legible variant of the canonical SVG (thicker strokes, brighter fills, bold text) in memory, render to PNG via headless Edge, compose onto a 1200×630 dark canvas. Working example: `scripts/gen-model-not-grader-cover.py`. The canonical SVG at `public/diagrams/<slug>.svg` is NOT modified; the variant is derived per-run. Worth the swap when the diagram is the article's central object rather than supporting illustration; the cover becomes more honest about what the article is than a title card can.
8. Decide if the argument earns an in-article figure. Most do not. If yes, follow one of the patterns: `scripts/gen-<slug>-diagram.py` (sketch register, see `gen-article-diagram.py` and `gen-ese-bot-diagram.py`) or `scripts/gen-<slug>-figure.py` (Tufte typographic, see `gen-senior-trust-figure.py`). Output to `public/diagrams/<slug>.svg`. Embed via `<figure class="article-sketch">` (borderless), distinct from `<figure class="article-figure">` (the polished card used for screenshots). Audit against `docs/writing-guide.md` Section 6, "Figures", before shipping any figure.
9. Run `npm run dev` and check the article reads cleanly cold.
10. **Cross-model review pass.** Paste the article body (or the live preview URL once deployed) into a different model (GPT, Gemini) or a fresh Claude session with no project context, using `templates/review-prompt.md` <!-- placeholder --> **(`templates/review-prompt.md` <!-- placeholder --> was not in `~/repos/agent-ready-papers/templates/` as of 2026-08-27 — the templates there are anti-hallucination, claim-registry, cost-log, decision-record, glossary, hypothesis-log, key-quotes, vv-framework, work-item, writing-guide. Use any cross-model review prompt until it reappears.)** Variant B (non-empirical) as the prompt. Address logic gaps, unsupported assertions, citation drift, and tone issues before pushing. Filter the review output against the project's voice rules in `docs/writing-guide.md` Section 6 (cross-vendor reviewers do not read your voice and will frequently suggest label-coining, subheadings, or popular-psychology references that the rule rejects). Per `docs/writing-guide.md` Section 7.
11. Commit and push to `main`. GitHub Actions rebuilds and deploys. **Pre-push gates:**
    - **Verification record present or skip recorded.** Confirm that step 3 was resolved either way. Either `docs/verification/<slug>.md` exists, or the draft's status header records why it was skipped. A missing verification record without a recorded skip-decision is the gotcha-log 2026-06-02 failure mode.
    - **Linked external repos are publicly accessible.** If the article inline-links to a GitHub repo (notably `agent-ready-papers` in the framework-handoff family), confirm public visibility before push: `gh api repos/<owner>/<repo> --jq .visibility` should return `public`. A 404'd primary-source link survives every other check, including the cross-model review pass that operates on prose rather than transport (gotcha-log 2026-06-05). This gate retroactively unbreaks earlier articles too: when `agent-ready-papers` flipped public on 2026-06-05, the same link in `verification-is-a-workflow-problem.astro` resolved without any code change. The pattern: link-visibility lives in repo-visibility, not in the .astro file.
12. **Delete the source draft** at `drafts/<slug>.md` once the article is live. `drafts/` is for in-progress work only. The canonical published copy lives at `src/pages/writing/<slug>.astro`; the verification record lives at `docs/verification/<slug>.md`; the LinkedIn cross-post (if any) lives at `memory/archive/posted-linkedin/<slug>.md`. The pre-publish markdown draft is redundant once those three exist.

## LinkedIn cross-post (after the article is live)

The default packaging for a published article is **all three surfaces**:

1. **Pulse article (long-form)**: body copied from the website article, with `Originally published at dev.jeroenveen.nl/writing/<slug>` footer.
2. **Short feed post**: links to the Pulse article (or to the website, depending on goal). Hook in first ~210 chars; one comment prompt at the end.
3. **Canonical home**: the dev.jeroenveen.nl article page itself.

What LinkedIn does without telling you:
- **It caches the preview image by URL.** Get the image right before the first paste. To change it later, give the file a new name; Post Inspector, a redeploy or a query string do not help. Check the deployed page's `og:image`, not the config (Quarto prefers a page's first figure over the site image: set `image:` in the page's own front matter).
- **It fixes the Pulse slug at the first draft title.** Leave the URL as a placeholder in the short post until the Pulse article is live.
- **It changes UK spelling to US.** Before copying Pulse text back to the site, check `-ise` endings and words like "math".

Draft both LinkedIn pieces in `drafts/<slug>-linkedin.md` before publishing. After posting:

1. Log the publish in `memory/external-comments.md` with all three URLs and a 5–7 day check-in note (which surface out-reached, what landed, what to feed into the next post).
2. Move the draft from `drafts/<slug>-linkedin.md` to `memory/archive/posted-linkedin/<slug>.md` and update its status header from "Ready to publish" (or similar) to "Published YYYY-MM-DD, see `memory/external-comments.md` for reception". The file preserves the full posted text for reuse as a template by future cross-posts. `drafts/` is for in-progress work only.

The `memory/archive/posted-linkedin/` directory has a record per cross-post. Two show the two ways to get there:
- `the-work-is-splitting.md`: drafted, posted, then moved here at the publish step. The default lifecycle.
- `ese-bot-eu-sovereign-rag.md`: reconstructed retroactively from the live URLs because the original short-post draft diverged from what shipped and was retired. The European-alternative framing was the live reframing.

Either path is acceptable. Default workflow: move the draft when the posted text materially matches it. For divergent posts (significant rewrites between draft and live), capture the live text directly into `memory/archive/posted-linkedin/<slug>.md` after publish.

The Pulse vs short-post-only choice is a tradeoff. Pulse gives more LinkedIn reach but creates a duplicate-content situation that hurts website SEO (LinkedIn Pulse can outrank a young site). Default to both surfaces while the site is young and inbound is thin; revisit when the site has authority.
