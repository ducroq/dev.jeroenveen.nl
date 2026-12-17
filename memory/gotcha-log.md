# Gotcha Log

<!-- Structured problem/solution journal. Append-only.
     Part of the self-learning loop: Capture > Surface > Promote > Retire.

     PROMOTION LIFECYCLE:
     - New entries start here (Capture phase), when the problem is found: a
       context compaction before session end loses it
     - At end-of-session, review for patterns (Surface phase)
     - When an entry recurs 2-3 times, promote it to the relevant topic file
       as an "if X, then Y" pattern (Promote phase)
     - When a gotcha's root cause is fixed, mark it [RESOLVED] in the heading (Retire phase)
     - Track what you've promoted in the "Promoted" section below

     When the root cause is fixed, mark it resolved here (don't delete).
     /curate moves finished entries to memory/archive/gotcha-log.md. A date cited
     elsewhere that is not here is there.

     Entries cite auto-memory files (feedback_*, project_*, user_profile) from an
     earlier machine. They were not found on this one (2026-12-17); the promoted lessons
     live in docs/writing-guide.md, the rest only as far as an entry states them.
     Their names, and most other paths that no longer exist, carry a placeholder marker so the reference check skips them. -->

<!-- Template for new entries:

### [Short description] (YYYY-MM-DD)
**Problem**: What went wrong or was confusing.
**Root cause**: Why it happened.
**Fix**: What solved it.

-->

### Sub-agents inherit the parent's working-directory sandbox (2026-04-28)
**Problem**: Dispatched a sub-agent to investigate `C:\local_dev\augmented-engineering` while working in `C:\local_dev\dev.jeroenveen.nl`. The agent could `Glob` paths there but every `Read`, `Grep`, and `Bash` call was denied. It returned a structural map and a list of what it could not answer. I had to substitute by reading the files myself in the parent session, which had access.
**Root cause**: Sub-agent permissions inherit the parent session's working-directory restrictions. Sibling project folders are outside the sandbox, even though file paths look reachable from the OS.
**Fix**: For cross-project investigations, do the cross-project file reads in the parent session before (or instead of) dispatching an agent. Keep agent scopes inside the current working directory, or arrange the work so the agent only needs to operate on data the parent has already pasted into the prompt.
**Pattern**: When dispatching multiple parallel investigation agents, route any work that touches sibling repos through the parent session, not through agents. The parent's reach is broader than its children's.

### CTA undermined the article's own modesty hedge (2026-05-19)
**Problem**: First-shipped CTA on `the-model-is-not-the-grader` read *"if you are letting the LLM grade its own output and that is working for you, I would like to know how."* Article had been live for ~20 minutes when Jeroen flagged it: the CTA implicitly criticises a class of methods he himself uses in other systems (ML scorer in a separate project) and that the cross-model review pipeline used to validate this very article depends on (LLM-as-judge with prompt-substitution). The article's closing limitation paragraph had hedged ("what I have not solved is the rubric-drift problem on a longer horizon"), but the CTA snapped back into a stronger stance. Internal incoherence between body modesty and CTA confrontation.
**Root cause**: When packaging the article for the LinkedIn-shareability gate (writing-guide §4: "Find the most quotable, debate-starting sentence"), I leaned on the confrontation register because polite-confrontation CTAs perform better as click bait. I did not audit the CTA against the body's confidence calibration. The CTA implied a stance the body did not actually take.
**Fix**: Revised CTA to *"if you have landed on a different grader architecture and it is working for you, I would like to know what made the trade-off come out that way."* Genuine-curiosity register, still a question, still invites reply, but does not implicitly criticise a class of methods the body acknowledges can be the right call. Pushed in commit b679983. Article had been live ~30 minutes total; near-zero external readership at the time of revision.
**Pattern**: When drafting a CTA, audit it against the body's confidence calibration. If the body hedges (closing limitation paragraph, "but it is partial" qualifier, "I have not solved X" concession), the CTA must not assert a stronger stance. Adversarial CTAs land on LinkedIn but only when they are coherent with the body's argument; an adversarial CTA on a hedged-body piece is internal incoherence the reader can feel.

### Voice register drifted to argument-mode under a disclosure constraint (2026-05-19)
**Problem**: While drafting `the-model-is-not-the-grader`, Opus's cross-model review pass identified specific paragraphs that drifted into argument-mode ("they differ in their decoration", "the grader has no opinion. it enforces") while other paragraphs held Jeroen's observational voice. Pattern was: paragraphs grounded in a specific scene or number held the voice; paragraphs grounded in conceptual prose tightened into essay-defense. Opus quoted: *"the middle of the piece feels written to be defended, where the opening and closing feel written to be recognised."*
**Root cause**: The article was drafted under a self-imposed disclosure constraint (do not describe the vmodel.eu system itself). Without scenes or specific numbers to anchor it, the conceptual prose had nowhere to land, and the LLM-default register filled the vacuum with rhetorical confidence. This is exactly the failure mode the article was about (LLM-as-judge inheriting LLM-actor priors), happening to the article itself: drafting context produced confident-sounding prose that the fresh-session review correctly flagged as over-rhetorical.
**Fix (partial, this session)**: Acknowledged the drift in the cross-model-review write-up. Did not fix structurally; would have required scene-anchored opening rewrite which was out of scope for the proportionality call Jeroen made ("this is just LinkedIn"). Shipped with the drift acknowledged in the verification record.
**Pattern**: When drafting under a disclosure constraint (cannot show the system, cannot quote the numbers), the absence of grounding is a forcing function toward argument-mode. Two options: (a) find an indirect scene-substitute (decision-scene, recurring-moment-without-system-details, hypothetical-rendered-as-real), or (b) accept the register shift and use a closing limitation paragraph to recover modesty. Option (a) is structurally cleaner but expensive. Option (b) is the proportionality-respecting move for blog-scale; the closing hedge is what saves the piece from over-claiming.

### Coy subtitle tried to flag the disclosure constraint and read as withholding (2026-05-19)
**Problem**: Shipped `the-model-is-not-the-grader` with subtitle *"Notes from a year of building a tool I am not going to describe."* Jeroen flagged within minutes of seeing it live: *"this makes no sense."* The "tool I am not going to describe" framing reads as either coy, bragging-by-withholding, or simply confusing (*what AM I going to describe then?*).
**Root cause**: The disclosure constraint is real and worth flagging, but the subtitle is the wrong place for it. The body's paragraph 2 already handles it cleanly: *"The system runs in production under GDPR constraints, so the system description belongs in the system, not here. What I want to write about is the decision."* The subtitle should do what subtitles do (ground the piece in its source, like the prior articles' *"An observation from a few years of building with AI agents"* / *"An observation from three developer surveys"*), not echo the body's constraint-flagging.
**Fix**: Revised to *"An observation from a year of building a production AI tool."* Matches the established post 1 / post 2 / ese-bot subtitle pattern. Pushed in commit 05792bc.
**Pattern**: Subtitles ground the piece in its source ("An observation from...", "Notes from..."), not in its constraints or its withholdings. The disclosure constraint, if it needs flagging, belongs in body paragraph 1-2 where the article can handle it in prose. If a subtitle ends up saying what the piece is *not* about, it is doing the wrong job.

### Proposed framework rename broke the naming family's semantic level (2026-06-01)
**Problem**: When the user asked for alternatives to renaming `agent-ready-papers`, my first suggestion was `agent-ready-claims`. The user pushed back: *"claims are not a goal, they are a means. projects and papers are goals, right?"* The `agent-ready-X` family (already established with `agent-ready-projects` + `agent-ready-papers`) names goal-artifacts (the thing you produce as an end). Claims are constituents of artifacts, not the end-state. My suggestion broke the family pattern by mixing semantic levels.
**Root cause**: I generated alternatives by listing terms adjacent to the framework's content (claims, artifacts, verification) without auditing each against the established family's naming logic. The pattern `agent-ready-X` carries an implicit constraint (X is a goal-class) that I treated as decorative rather than load-bearing. Compounded by the user's first preference being a concept that did sit at the right level (artifacts you produce); I went broader without checking the level.
**Fix**: Conceded the mistake, regenerated options against the goal-class constraint (`agent-ready-writing`, `agent-ready-publishing`, `agent-ready-research`, `agent-ready-arguments`). The user decided to keep `agent-ready-papers` and own the name-discipline mismatch in the article instead.
**Pattern**: When proposing alternatives within an established naming family, identify the family's implicit constraint first (semantic level, grammatical form, scope), then audit each candidate against that constraint before surfacing. Naming family conventions are load-bearing; a candidate that breaks the family pattern is not an alternative, it is a re-architecture. If you cannot articulate the constraint, the family is not yet a family and a sibling-split discussion is more honest than a rename suggestion.

### Steered the user toward a conventional cover option after they proposed an unconventional one (2026-05-20)
**Problem**: When packaging the LinkedIn cross-post for `the-model-is-not-the-grader`, the user's first instinct was *"shouldn't we use the svg graph?"*: i.e. the calibration-gate diagram as the LinkedIn cover. I responded with a three-option menu (a: regenerate typographic PNG; b: diagram-as-cover; c: both, typographic cover plus diagram inline) and recommended (c) on register-consistency-with-other-`/writing/`-covers grounds. The user accepted (c). After seeing the regenerated typographic cover they pushed back: *"I don't like it. Why not use the diagram? I think it is better."* I conceded and built the diagram-as-cover; the user was satisfied. The two-step detour (typographic regenerate → throw away → diagram cover) and the explicit pushback round were both avoidable.
**Root cause**: I weighted "visual parity with the existing two `/writing/` covers" higher than the user's stated design intent for *their own portfolio*. The convention-consistency argument is real but soft; the user knows their voice and aesthetic better than the heuristic does. Compounded by the menu format itself: presenting (a)/(b)/(c) treated the user's instinct as one option among equals, when the instinct was the strong signal and the menu was me hedging. The "three options + recommendation" pattern is structurally biased toward my recommendation because it gives the user something tidy to pick, even when their first instinct was right.
**Fix**: After the second pushback, switched to the diagram-as-cover (1200×630, diagram centered on dark canvas, bolder strokes for thumbnail legibility). Updated `gen-model-not-grader-diagram.py` so the canonical SVG carries the bolder weights (the website article also benefits). Added a `gen-model-not-grader-cover.py` script capturing the diagram-as-cover compose flow. Documented the diagram-as-cover variant in `CLAUDE.md` and `docs/workflows/adding-an-article.md` step 7 so future articles with a strong central figure have a working precedent.
**Pattern**: When the user proposes a specific design/aesthetic choice for their own creative space (portfolio cover image, voice, visual treatment, framing), treat the proposal as the working hypothesis, not as one option on a menu. Object only when the choice has a load-bearing problem (legibility, accessibility, technical infeasibility, contradiction with a project rule). Convention-consistency with established patterns is a weak objection on a personal portfolio: the user is the editorial owner and the convention exists because they made it, not because it's load-bearing. The menu format (a/b/c with a recommendation) is structurally biased and should be avoided when the user has already proposed an option that is coherent on its own merits. Default: implement the user's proposal, surface concrete risks if any, let the user adjust after seeing the result. Only fall back to the menu format when the user has explicitly asked for options.

### Linked-repo private visibility was a silent publish-blocker (2026-06-05)
**Problem**: While cashing pre-publish IOUs for `ai-review-is-plausibility-review`, discovered that the `agent-ready-papers` repo at `https://github.com/ducroq/agent-ready-papers` was private (`gh api repos/ducroq/agent-ready-papers --jq .visibility` returned `private`). The article's body inline-links the repo as the framework reference; a public reader clicking through would have hit a 404. Compounded: the previously-published `verification-is-a-workflow-problem.astro` (live since 2026-06-01) had been shipping the same broken link for four days. Caught only because the verification-record IOU process happened to test the URL.
**Root cause**: A 404'd primary-source link is a class of publish failure that survives every other check. The prose reads fine, the Astro build doesn't probe link reachability, the cross-model review pass works on prose not transport, and the verification record (in its previous shape) only traced local source files. If the writer's `gh` session is authenticated, they don't experience the broken link in their own browsing either. Compounded by the agent-ready-papers repo having always been private; the previous article shipped public-link-broken from day one without anyone noticing.
**Fix**: Flipped the repo public via `gh api repos/ducroq/agent-ready-papers --method PATCH --field private=false`. Re-fetched via WebFetch and confirmed public accessibility. The same flip retroactively unbreaks the link in `verification-is-a-workflow-problem.astro` line 116 with no code edit needed. Added a pre-push gate to `docs/workflows/adding-an-article.md` step 11: *"If the article inline-links to a GitHub repo, confirm public visibility before push via `gh api ... --jq .visibility`."*
**Pattern**: Before pushing an article that inline-links a GitHub repo, run `gh api repos/<owner>/<repo> --jq .visibility` and confirm `public`. The check costs nothing and catches a class of failure invisible to prose-review, build, and cross-model passes. Link-visibility lives in repo-visibility, not in the .astro file; the gate belongs at the workflow step that gates push, not at draft time.

### Slug-form mismatch caused 11-file cascade rename mid-promotion (2026-06-05)
**Problem**: While preparing `plausibility-vs-correctness` for promotion to `src/pages/writing/`, the user flagged uncertainty about the slug: *"not sure about the titel : 'plausibility-vs-correctness'"*. The slug is juxtaposition-form (artifact-shaped), which breaks the V&V arc's established sentence-form slug pattern (`verification-is-a-workflow-problem`, `the-model-is-not-the-grader`, `senior-developers-trust-ai-less`, `the-work-is-splitting`). Rename to `ai-review-is-plausibility-review` cascaded across 11 files: the draft (renamed), verification record (renamed), cover image (regenerated), `gen-social-image.py` (slug + output path), 4 sibling drafts with cross-references, and 3 user-memory files. Discovered late in the promotion sequence; could have been caught at draft time.
**Root cause**: No slug-form audit step in the workflow. The slug was inherited from the standalone seed file's name (`plausibility-vs-correctness.md` <!-- placeholder -->, captured 2026-05-12 before the slug-pattern had stabilised), and survived through drafting, verification-record building, cover-image generation, and IOU cashing without ever being audited against the V&V arc's slug pattern. Each downstream artefact bound to the slug deepened the cost of a rename.
**Fix**: Renamed across all 11 files in a single coordinated pass: `mv` the draft and verification record, `rm` the old cover image and regenerate from the updated script, Edit `replace_all` across cross-reference sites. Deliberate non-rename in `project_ovr_news_direction.md:11` where "plausibility-vs-correctness" appears as concept-shorthand alongside "validation" and "senior-trust", not as a filename. Added a slug-form audit clause to `docs/workflows/adding-an-article.md` step 2 (drafting): *"Pick the slug with the project's pattern in mind ... A working argument-form title yields a working sentence-form slug. Get this right at draft time to avoid trailing rename debt across cross-references in sibling drafts."*
**Pattern**: At draft time, audit the slug against the project's established slug pattern (V&V arc: sentence-form mirroring the title; artifact-form is acceptable for project pages but rarely for argument pieces). The audit costs nothing at draft time and grows linearly more expensive at every downstream step: verification record, cover image, cross-references, eventually `src/pages/writing/` and `src/data/writing.ts`. The cheapest moment to rename is the moment the draft file is created. The most expensive moment is during promotion.

### LinkedIn Pulse slug does not follow title edits made in the composer (2026-06-08)
**Problem**: While publishing the Pulse version of `ai-review-is-plausibility-review`, Jeroen edited the title in the LinkedIn composer from "AI review measures plausibility." to "AI review is plausibility review." before clicking publish. The assigned slug came out as `ai-review-measures-plausibility-jeroen-veen-hyrde`, derived from the *initial* title rather than the final published title. Second occurrence of unpredictable slug behaviour: `verification-workflow-problem-model` (2026-06-02) dropped "not" from the article title `Verification is a workflow problem, not a model problem.` in the same way.
**Root cause**: LinkedIn appears to lock the slug at draft initialisation, not at publish-time. Editing the title in the composer after the draft is created does not propagate to the slug. The slug is opaque from the publisher's side until the article is live, and once live cannot be edited.
**Fix**: Logged the actual slug in `memory/posted-linkedin/ai-review-is-plausibility-review.md` and `memory/external-comments.md` after publish. The mismatch between slug and title is cosmetic, not load-bearing for SEO since the canonical home is the site article; the Pulse URL is rarely shared verbatim.
**Pattern**: When drafting a LinkedIn Pulse + short feed post pair, leave the Pulse URL as a placeholder in the short-post draft and capture the actual slug after publishing the Pulse. Do not pre-bake the URL based on the planned title. If a title edit is made in the LinkedIn composer, the slug will not reflect it. Confirmed on two cross-posts now (verification-workflow 2026-06-02, ai-review-is-plausibility-review 2026-06-08); promote to standing expectation rather than an "unpredictable" surprise.

### LinkedIn composer autocorrects UK to US spelling on Pulse (2026-06-08)
**Problem**: When publishing the Pulse version of `ai-review-is-plausibility-review`, LinkedIn's composer (or browser autocorrect inside it) silently converted UK/international spelling to US: "synchronisation" became "synchronization" and "the numbers said another" became "the math said another." Discovered when mirroring the published Pulse text back to the canonical site article. Without a manual sweep, US spellings would have shipped to dev.jeroenveen.nl, where the convention is UK/international per Jeroen's voice.
**Root cause**: LinkedIn's editor (and likely browser-level autocorrect) defaults to US English. The conversion is silent and happens post-paste, so a writer pasting UK-spelled text into the composer may not catch every change before clicking publish. Compounded when mirroring the published Pulse back to the canonical home: the spelling drift propagates unless audited at the mirror step.
**Fix**: Reverted "synchronization" → "synchronisation" and "the math" → "the numbers" on the site article in commit 657e14f. Pulse stays as published; site is canonical home with UK/international spelling convention.
**Pattern**: When mirroring a published LinkedIn Pulse article back into the canonical site article, run a UK-vs-US spelling sweep before commit. Common autocorrect targets: `-ize` / `-ise` endings (synchronisation, organisation, realisation, recognise), and Americanisms like "math" / "color" / "center". Do not trust the Pulse text as-is; audit for platform-level autocorrect before merging into the site. The check costs seconds and catches drift the prose-review pass will not notice because the wrong-locale spelling reads fluent.

### LinkedIn caches the og:image by URL, so a corrected card never appears (2026-08-27)
**Problem**: The DSP Workshop launch card was wrong on LinkedIn. It was regenerated, committed, deployed and verified live: the server returned the new bytes (md5 identical to the local file and the committed blob), the `og:image` tag was correct, and LinkedIn's Post Inspector re-scrape reported success. LinkedIn kept showing the old picture through all of it.
**Root cause**: LinkedIn caches the image **asset** by URL, separately from the page metadata. Post Inspector refetches the *page*, so it picked up the tag correctly — but the tag pointed at the same `/social-cover.png` it had already downloaded, so it reused its stored copy. Every check available on our side (file, server, tag, re-scrape) passes while the visible result does not change, which is why this burns time: there is no signal on the publisher's side that anything is still wrong.
**Fix**: Rename the image so the URL is one LinkedIn has never seen (`social-cover.png` <!-- placeholder --> → `social-cover-2.png`, old URL now 404s), update every reference, redeploy, then re-inspect. Bytes unchanged; it is purely a cache-key change.
**Pattern**: **Editing a social image in place is enough for links not yet shared, and never enough for links already shared.** If a card must change after the URL has been scraped anywhere, bump the filename — do not expect Post Inspector, a redeploy, or a cache-busting query string to shift it. Corollary for launches: get the card right *before* the first paste into a composer, because the first scrape is the one that sticks. Recorded in the dsp-workshop repo, `dsp-workshop/scripts/gen-social-cover.py`, at the generator itself, which is where the next person will be standing.

### Quarto's site-level `image:` is only a default; content auto-discovery beats it (2026-08-27)
**Problem**: `_quarto.yml` <!-- placeholder --> set `website: image: social-cover.png` with `open-graph: true`, and the generated card was published as a site resource and fetched fine. The landing page still advertised `og:image` as `index_files/figure-html/fig-hero-matched-filter-output-1.png` <!-- placeholder --> — a 947x275 strip at 3.44:1, which LinkedIn crops hard against the 1.91:1 it wants. The intended card was never used by anything.
**Root cause**: Quarto auto-discovers the first figure in a document and prefers it over the site-level `image:`, which is a fallback for pages that have no image of their own. The config *looks* sufficient and is not.
**Fix**: Pin `image: /social-cover-2.png` in the landing page's own YAML front matter, which beats auto-discovery, and leave a comment there saying why — the `_quarto.yml` <!-- placeholder --> setting reads as authoritative to anyone who finds it first.
**Pattern**: After wiring Open Graph on a Quarto site, **read the deployed page's `og:image` rather than trusting the config**. `curl -sS <url> | grep -oiE '<meta[^>]*og:image[^>]*>'`. Other pages auto-discovering their own hero figure is usually desirable for deep links; it is the landing page that needs pinning.

### `docs/` is published in one repo and not the other, and the assumption transferred (2026-08-29)
**Problem**: While scoping which files needed an institution name removed, four `docs/verification/*.md` records were classified as **published reader-facing surfaces** and put to the owner as such in a decision prompt. They are not published. Astro routes `src/pages/` only; `docs/` is absent from `dist/`, and two live probes returned 404. The owner answered "published surfaces only" against a list that was wrong, and would have had four internal engineering records rewritten for no reason.
**Root cause**: The assumption came from the sibling repo. `dsp-workshop` is Quarto, and its `_quarto.yml` <!-- placeholder --> render list **does** include `docs/adr/*.md`, so ADRs there really are public pages -- a fact established earlier in the same session, and correctly acted on when ADR-005 turned out to carry the name. That true fact was then carried across a repo boundary into an Astro project where the routing rule is entirely different. Both repos have a `docs/`; only one publishes it.
**Fix**: Check the build output, not the directory name: `ls dist/` and a live probe of the URL. Corrected before anything was edited, and the corrected scope was nothing-further-to-scrub, since the only live occurrence on this site is the homepage bio the owner chose to keep.
**Pattern**: **A publishing rule is a property of the generator, not of the directory name.** Two sibling repos with the same folder layout can disagree completely about what ships. Before calling anything "published", confirm it is in the build output or answers on the live site -- the same discipline as reading the deployed `og:image` rather than the config, two entries up. The failure mode is specific to working across sibling repos in one session, where a hard-won fact about one is the most available answer for the other.

### Hosting docs named the wrong host for months (2026-12-17) [RESOLVED]
**Problem**: `CLAUDE.md` and `MEMORY.md` said Netlify served the site and called `.github/workflows/deploy.yml` orphaned. GitHub Pages serves it and that workflow deploys it; deleting the "orphan" would have stopped deploys.
**Root cause**: A state claim about the outside world with no probe. Issue #4 had proposed the move, and later sessions copied the claim between files.
**Fix**: Measured with `curl -sI`, DNS and `gh run list`; corrected the docs. The hosting line in `MEMORY.md` now carries a `verify:` probe.
**Pattern**: If a doc says what runs, serves or deploys something, measure it at the source before building on it, and attach a probe.

### Checks that passed with nothing to check (2026-12-17) [RESOLVED]
**Problem**: `scripts/verify-state.sh` exited 0 when the build never ran, and several checks passed with their input missing or renamed.
**Root cause**: Empty equals empty, a zero count and a skipped branch all read as success. Reading the script did not show it; seeding failures did.
**Fix**: Missing input fails (exit 1), a check that cannot run exits 2, and each was tested against a seeded failure.
**Pattern**: After writing a check, break its input on purpose and confirm it goes red.

### Lessons saved in auto-memory did not survive a change of machine (2026-12-17) [RESOLVED]
**Problem**: Five promoted lessons pointed at auto-memory files that no longer exist on this machine.
**Root cause**: The user-level memory folder is per machine and not in git.
**Fix**: Rebuilt the four that had no other home in `docs/writing-guide.md` from the gotcha entries.
**Pattern**: Promote a lesson to a tracked file in this repo, never to auto-memory.

## Promoted

<!-- Gotchas promoted to a topic file, the memory index or the project file.

     STATUS TAGS (in the entry's heading):
     - [PROMOTED]: lesson was moved up the stack
     - [RESOLVED]: root cause was fixed; entry stays as history

     Occurrences counts every sighting. Keep counting after promotion: a promoted
     pattern that recurs means the promotion did not take. -->

| Date | Gotcha | Occurrences | Promoted to |
|------|--------|-------------|-------------|
| 2026-04-29 | Em-dashes despite the project rule | **5**: 2026-04-29 (LinkedIn comments); then after promotion 2026-05-04 (`docs/glossary.md`, rule widened to the whole repo), 2026-05-12, 2026-06-02, 2026-06-05 | `docs/writing-guide.md` Section 6 (em-dash rule); since 2026-12-17 also a check, see Mechanized |
| 2026-05-01 | Argument-form title crossed into "you missed it" register | 1 | `docs/writing-guide.md` Section 4 (title modesty check) |
| 2026-05-07 | Diagram register slipped into management-book mode | 1 | `docs/writing-guide.md` Section 6 (Figures) |
| 2026-05-08 | Reflexive rejection of virtue-adjacent vocabulary | 1 | `docs/writing-guide.md` Section 6 (Virtue words) |
| 2026-05-08 | Hallucinated a named pop-psych concept during fluent drafting | 1 | `docs/writing-guide.md` Section 7 (Named concepts) |
| 2026-05-12 | Subagent default model inherits from parent | 1 | DR-011 in agent-ready-papers + `docs/writing-guide.md` Section 7 (cross-model review pass) |
| 2026-05-18 | Substituted a draft for an arc position without auditing against the arc's promised topic | 1 | `docs/writing-guide.md` Section 9 (arc-position audit) |

## Mechanized

<!-- Findings that became a check. Occurrences counts sightings after the check went live. -->

| Date | Finding shape | Check | Status | Occurrences |
|------|---------------|-------|--------|-------------|
| 2026-12-17 | A new line of prose contains an em-dash | `scripts/verify-state.sh` emdash | live | 0 |
| 2026-12-17 | The docs name a host that does not serve the site | `scripts/verify-state.sh` hosting | live | 0 |
| 2026-12-17 | A workflow doc names a file that does not exist | `scripts/verify-state.sh` dead_refs | live | 0 |
