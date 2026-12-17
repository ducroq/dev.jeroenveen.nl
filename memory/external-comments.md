# External Comments Log

Reactions and replies posted on LinkedIn or other external platforms. Captured here so we can revisit framing, track which threads we've engaged with, and reuse phrasings later.

Entries before 2026-06-02 are in `memory/archive/external-comments.md`.

## 2026-08-27 — Publish: DSP Workshop launch (dsp-workshop.nl)

**Surface shipped:** short LinkedIn feed post (link share), no Pulse article, no `/writing/` piece.
- Post: https://www.linkedin.com/posts/jeroen-veen-3244444_dsp-workshop-activity-7498650986190671872-ZjDt
- Shortlink: https://lnkd.in/p/es_nRH6W
- Activity id: `7498650986190671872` — embed urn is a *different* id,
  `urn:li:share:7498650985339240448` (LinkedIn mints share and activity ids separately; the embed
  iframe uses the share urn, the public permalink uses the activity id)
- Embed: `<iframe src="https://www.linkedin.com/embed/feed/update/urn:li:share:7498650985339240448?collapsed=1" height="548" width="504" frameborder="0" allowfullscreen title="Embedded post"></iframe>`
- Target: https://dsp-workshop.nl

Tracking parameters (`utm_source`, `utm_medium`, `rcm`) stripped from the shared URL before
logging: `rcm` carries a member token and does not belong in a committed file.

**Posted body:**

> Most DSP teaching stops at the Python or Matlab prototype. The part that actually breaks is what comes next: the same filter in C or VHDL, on a part with no floating-point unit, where an elegant biquad becomes a question about coefficient scaling and headroom.
>
> I have been putting years of DSP course material into one place, and it is now live at dsp-workshop.nl.
>
> Twelve chapters from sampling through filter design, dozens of standalone topics, and over a hundred exercises. Thirty pages put the embedded C next to the theory, from an 8-bit AVR up to a Cortex-M33 with an NPU, and a couple go to VHDL. Python and scipy throughout.
>
> Which DSP topic did you end up learning twice, once in theory and then again on hardware?

**Hashtags:** added by edit after posting (they were forgotten in the original):
`#DSP #SignalProcessing #EmbeddedSystems #Python #EngineeringEducation`

**Audience note, and why this post is different from the rest of this log.** Jeroen's read of his
own following (2026-08-26): **old DSP colleagues and former students**, NOT the AI/V&V audience
the `/writing/` corpus was built for. Every choice followed from that. An earlier draft aimed at
the V&V following and had to be scrapped.

**Two drafting corrections worth carrying forward:**
1. The first draft led with the site's build-provenance tiers ("zero have been built and measured
   on a bench"). **That was false about the author** and was cut. Those tiers describe what a
   *page* carries as on-page evidence; they are not a record of what has been built and measured
   over a career, and they read as one outside the repo. Keep them out of external copy.
2. The V&V mechanism was deliberately left out of this post entirely (decided 2026-08-27). It is
   a second theme competing with the comment prompt, it suits a different audience, and it was
   mid-refactor at the time. It remains a candidate `/writing/` piece.

**Card / og:image saga, worth knowing before the next launch.** The site had no Open Graph tags at
all, so the link previewed bare; that was GH #47's open-graph half, shipped the same day. Then the
card would not update on LinkedIn despite a correct deploy and a successful Post Inspector
re-scrape: **LinkedIn caches the image asset by URL, separately from the page metadata.** Only
renaming the file (`social-cover.png` -> `social-cover-2.png`, old URL now 404) forced the
refetch. Rule: editing the image in place is enough for new links, never for links already
shared. Recorded in `dsp-workshop/scripts/gen-social-cover.py`.

**Reception data (captured 2026-08-29, post is 2 days old, LinkedIn analytics export
`SinglePostAnalytics_Jeroen Veen_7498650986190671872.xlsx`):**
- **90,201 impressions, 65,264 members reached.** 1.38 impressions per member.
- 1,077 social engagements (1.19% of impressions): **472 reactions, 17 comments, 29 reposts,
  516 saves, 43 sends.**
- **729 link clicks to dsp-workshop.nl** — 0.81% of impressions, 1.12% of members reached.
- 351 profile viewers, **400 followers gained**.

**This breaks the scale of every prior measurement in this log.** 10.6x the previous outlier
(`senior-developers-trust-ai-less`, 8,521 imp) and 54-144x the V&V cross-post cluster
(1,668 / 1,650 / 1,250 / 628). The relevant comparison is not "which post did better" but
"this is a different distribution regime."

**What the data says, in order of how much it should change future decisions:**

1. **Saves (516) exceed reactions (472).** Every prior post in this log scored 0 or 1 save. This
   is reference-material behaviour, not agreement behaviour: people filed it to come back to.
   An artifact that is *useful* is saved; an argument that is *agreeable* is reacted to. The V&V
   arc has been optimising the second signal against an audience that only ever produced it once.
2. **More followers gained (400) than profile views (351).** People followed straight off the
   post without vetting the profile first. Prior posts gained 0-1 followers each. The artifact
   carried the credibility; the profile did not have to.
3. **Comments cleared the forecast in absolute terms and failed it per impression.** 17 comments
   is 5x the previous maximum (3), but only **1.9 comments per 10k impressions** — the thinnest
   yield in the log (`the-work-is-splitting` ran ~18 per 10k). Reach was won by the artifact, not
   by the prompt. Do not read 17 comments as evidence the memory-question CTA worked.
4. **The audience is not the one the post was written for.** Top location is **Greater Bengaluru
   Area (4%)**, ahead of Amsterdam (3%), Brabantine City Row (3%), Rotterdam/The Hague (3%).
   Seniority skews **Entry 36% / Senior 28% / Training 7%**. Titles run Software Engineer 4%,
   Professor 3%, Research Assistant 3%, Postdoc 2%, Teaching Assistant 1%, Lecturer 1%.
   Industries: Higher Education 9%, Research Services 9%, Semiconductor Manufacturing 8%,
   Software Development 8%. Companies (all <1% each, i.e. broad not concentrated): Qualcomm,
   ASML, Synopsys, Intel, Apple, TI, Analog Devices, TU Delft, AMD.

   The post left the following entirely and travelled on topic — into a global, student- and
   academia-heavy DSP/embedded audience. The "old DSP colleagues and former students" audience
   model was the right thing to *write for* (it produced a post that reads as useful to anyone
   learning DSP on hardware) and the wrong thing to *predict distribution from*.

**Carry forward:** a durable artifact with a public URL distributes on a different mechanism than
an argument does. The V&V cross-posts asked a narrow audience to agree with a frame; this asked a
large audience to keep something. When the next `/writing/` piece is planned, the question to ask
first is whether it is a thing someone would save, not whether the frame is adoptable.

**Closed 2026-12-17:** the bet on this post is in `memory/archive/hypothesis-log.md`. Its numbers held; who commented was never classified.

---

## 2026-06-02 — Publish: "Verification is a workflow problem, not a model problem" (V&V arc, interleaved evidence-from-own-work)

**Surfaces shipped (both live):**
- Short LinkedIn post (link share): https://www.linkedin.com/posts/jeroen-veen-3244444_ai-productionai-augmentedengineering-activity-7467455776672972800--QlF
- LinkedIn Pulse (long-form): https://www.linkedin.com/pulse/verification-workflow-problem-model-jeroen-veen-6nrie/
- Canonical home: https://dev.jeroenveen.nl/writing/verification-is-a-workflow-problem/

**Strategy choices (worth re-examining after data comes in):**
- **Both surfaces** (Pulse + short feed post). Default for the V&V arc continuation; matches `the-work-is-splitting`, `senior-developers-trust-ai-less`, `the-model-is-not-the-grader`.
- **Frame-traveling design:** "verification lives in the workflow, not the model" is intentionally adoptable as a frame. Per `project_linkedin_post_reception_patterns.md`, frame-adoptable framings earn saves and reposts (the `the-work-is-splitting` signal); travel observations do not.
- **Hashtag set:** `#AI #ProductionAI #AugmentedEngineering`, same as `the-model-is-not-the-grader`, sibling shipped-system register.
- **Hook (short post):** frame-claim hook ("The verifier has to be outside.") as the first line, then the €5k case as supporting evidence. The frame-claim-first pattern landed the saves on work-splitting; concrete-case-first is the natural alternative if reception underperforms.
- **CTA structure:** "Where have you seen verification at the wrong layer catch up with you?" Medium-tight (specific topic, personal-experience question). Calibration test against the over-tight model-not-grader CTA that zeroed out comments at 1,250 impressions. Target ≥1 comment, ideally ≥3.
- **vmodel.eu non-disclosure:** the article does not name vmodel.eu. The €5k case is a *different* shipped system (personal hardware research, not the production AI). If asked "is this vmodel?", honest answer is no. That one is the system referenced in `the-model-is-not-the-grader`.
- **Cover image:** typographic (default per `docs/workflows/adding-an-article.md` step 7). Not diagram-as-cover; the article's central object is the workflow argument rather than a single figure.

**Pulse URL note:** LinkedIn assigned slug `verification-workflow-problem-model-jeroen-veen-6nrie`. Dropped "not" from the article title, kept "model". The draft's placeholder URL guess (`verification-workflow-problem-not-model-jeroen-veen`) was wrong; replaced with actual after publish. Worth remembering: LinkedIn's auto-slug is unpredictable in negation handling.

**Reception checkpoint (~5–7 days post-publish, target check date 2026-06-08):**
- Reach band (narrow/dense vs broad/shallow): expect narrow/dense given the frame-traveling design and #ProductionAI hashtag. Baseline: `the-model-is-not-the-grader` 1,250 impressions / 19 Pulse views.
- CTR to Pulse: target ≥1.5% (work-splitting baseline 1.4%, the-model-is-not-the-grader 1.52%).
- Comments: target ≥1, ideally ≥3 (calibration test for the medium-tight CTA vs the over-tight model-not-grader CTA that returned zero).
- Saves: any save is a frame-adoption signal; pay attention to whether the workflow-vs-model frame travels. Two prior posts have earned saves (`the-work-is-splitting`, `the-model-is-not-the-grader`); frame-claim hook + adoptable framing should be the strongest save-earning combination so far.
- Reposts: still zero on every post in the four-post baseline. A repost here would be the first signal that an adoptable frame can earn public endorsement, not just private save.

**Full text of both posted surfaces:** captured at `memory/posted-linkedin/verification-is-a-workflow-problem.md`.

---

## 2026-06-08 — Publish: "AI review is plausibility review." (V&V arc, register experiment)

**Surfaces shipped (both live):**
- Short LinkedIn post (link share, with Pulse auto-card): https://www.linkedin.com/posts/jeroen-veen-3244444_ai-productionai-augmentedengineering-activity-7469630799009574912-3TEj
- LinkedIn Pulse (long-form): https://www.linkedin.com/pulse/ai-review-measures-plausibility-jeroen-veen-hyrde/
- Canonical home: https://dev.jeroenveen.nl/writing/ai-review-is-plausibility-review/

**Register experiment — explicit framing:**

This is a deliberate noise-injection / register experiment, not a standard cross-post. The previous four cross-posts have produced a tight cluster of low-engagement outcomes (verification-workflow 628 imp / 0 comments / 1 save; the-model-is-not-the-grader 1,250 / 0 / 1; the-work-is-splitting 1,650 / 1 / 1; senior-developers-trust-ai-less the only broad outlier at 8,521 / 0 / 0). Always sampling the modesty-register neighborhood is producing only one shape of distribution. This post tests whether a louder, more conversational register breaks out.

**Baseline (modesty register):** verification-workflow (2026-06-02), nearest comparable — same V&V arc, same hashtag set, same shipped-system register, frame-claim hook, open-question CTA. 628 imp / 0 comments / 0 reposts / 1 save / CTR 1.9%.

**Variant (this post, louder/conversational register):**
- **Hook:** concrete stakes-first ("We almost built expensive hardware using flawed math")
- **First-person:** "we" throughout (vs. "I" in baseline)
- **Voice/register:** conversational, idiom-rich ("smart-sounding prose," "skimmed past," "spin up," "vibe check")
- **Frame line:** absent; substituted by closing imperative ("Make it do the work itself")
- **Closing CTA:** imperative statement, not a question
- **Format:** single block, no paragraph breaks
- **Pulse linkage:** auto-card on post (URL not in body but card preserves CTR-to-Pulse measurability)
- **Pulse title chosen:** "AI review is plausibility review." (frame-claim form) rather than site article's "AI review measures plausibility." (measured form)

**Held constant:** V&V arc, hashtag set (#AI #ProductionAI #AugmentedEngineering), both surfaces shipped, Pulse + auto-card combination.

**Confounds (acknowledged honestly):**
- The louder register changes multiple levers at once (hook + first-person + voice + closing structure + paragraph format). Cannot isolate which lever produced any effect.
- Day-of-week differs: verification-workflow shipped Tue 2026-06-02; this shipped Mon 2026-06-08. Algorithmic distribution can vary by day.
- The hook is genuinely stronger ("we almost built expensive hardware") independent of register. Even if reach lifts, the register may not be the cause.

**Reception checkpoint (~5–7 days post-publish, target check date 2026-06-15):**
- Reach: ≥1,000 imp signals the noise-injection helped distribution (back to model-not-grader baseline or above). If only matches verification-workflow (~600), the louder register did not break the narrow distribution.
- CTR to Pulse: target ≥1.5%. Auto-card present, so measurable.
- Comments: target ≥1. The closing imperative is structurally harder to comment on than an open question, so any comments would be unusual and meaningful.
- Saves: ≥1. The explicit frame line is gone; saves would have to come from the hook strength rather than from a quotable frame.
- Reposts: still watching for the first across the cross-post baseline.

**Decision rules after the data comes in:**
- **Louder register beats baseline on reach AND produces ≥1 comment:** modesty register *was* the binding constraint; the next post tests a calibrated middle register (some loosening of voice, keep the frame line and the question CTA).
- **Louder register beats baseline on reach but still zero comments:** distribution is hook-driven, not register-driven; engagement is CTA-driven independent of register. Next post: strong hook + question CTA + restored frame line.
- **Louder register matches baseline (~600 imp, zero comments):** modesty register was not the binding constraint. The arc itself may be the filter. Possible to consider a non-arc topic for the next cross-post, or accept that V&V is a low-engagement-but-credibility-accruing topic.
- **Louder register underperforms baseline:** register matters in the wrong direction. The modesty register was actually *helping* among the audience that does engage. Return to baseline.

**Notes:**
- LinkedIn auto-slug was unpredictable again: published Pulse title was "AI review is plausibility review." but the assigned slug used the *measured*-form ("ai-review-measures-plausibility"). Possibly LinkedIn slugged from the initial draft title before publish-time edit. Worth a pattern note: do not rely on slug matching the final title.
- Pulse cover image (regenerated typographic cover with "plausibility." in amber) was uploaded; matches the article title.

**Full text of both posted surfaces:** captured at `memory/posted-linkedin/ai-review-is-plausibility-review.md`.
