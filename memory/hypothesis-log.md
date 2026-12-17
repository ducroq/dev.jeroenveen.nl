# Hypothesis Log

Provisional editorial positions under observation. Each entry is a bet whose evidence to confirm or revise lives in the future. Different from:

- **`drafts/<slug>.md`** — articles in progress; not yet a bet
- **commit messages / editorial decisions** — decisions accepted, with rationale frozen
- **`memory/gotcha-log.md`** — problems encountered & solved

Lifecycle: **open** → dormant → revisit (with evidence) → resolved (close or promote to a memory entry / writing-guide update / ADR).

**How to use this file:**

- Add an entry when you take a provisional position you want to revisit later — typically a frame, a reframe, a positioning bet, or a reception check.
- Each entry has a `Review by:` date and a `Revisit trigger:` so `/curate` can surface due items at session start.
- The **Method** field pins the falsification criterion *before* the data lands. Don't loosen Method when the answer arrives; if you want to redefine the bet, open a new entry.
- When an entry is resolved, move it to `## Resolved` with a one-line outcome.
- Keep entries tight. If an entry grows a plan, it becomes a TODO; if it grows a rationale, it becomes a writing-guide update.

## Entry template

```markdown
### [YYYY-MM-DD] One-sentence position

**Position (provisional):** What you're betting on, with concrete forecasts. Cite the evidence that motivates the bet.

**Alternative:** The failure mode you'd see if the position is wrong, with a *signal* — not just "it could fail." Tell future-you exactly what observation would refute the Position.

**Method:** How you'll test it later. Pre-commit the falsification criterion.

**Revisit trigger:** What event causes the entry to become reviewable. Prefer evidence triggers over calendar triggers when the data drives the decision.

**Review by:** YYYY-MM-DD — backstop date. `/curate` flags entries past this.

**Domain:** Tags for filtering (e.g. "WHY arc", "AE positioning", "reception monitoring")
**Status:** open | open (low priority) | open (blocked on X) | dormant
```

---

## Open

### [2026-08-27] A DSP-native post lands with a following the V&V corpus has been feeding

**Position (provisional):** The DSP Workshop launch post (https://www.linkedin.com/posts/jeroen-veen-3244444_dsp-workshop-activity-7498650986190671872-ZjDt) will outperform the V&V-arc posts on *comments* specifically, because it asks for a memory rather than an opinion ("which DSP topic did you end up learning twice, once in theory and then again on hardware?") and because Jeroen's read of his own following is old DSP colleagues and former students, not the AI/verification audience the `/writing/` corpus was written for. Forecast: **>= 8 comments and >= 40 reactions within 7 days**, with a visible share of comments coming from people who are former students or ex-colleagues rather than the usual AI-adjacent commenters.

**Alternative:** The following has drifted toward the AI/V&V topic to the point that DSP reads as off-topic, and the post gets reactions without conversation. **Signal:** high reaction-to-comment ratio (reactions >= 40 but comments < 5), or comments dominated by the same AI-adjacent names that engage with the V&V posts. That would mean the "old DSP colleagues" audience model is wrong — or right about who *follows* and wrong about who still *reads* — and future DSP material needs its own distribution rather than this feed.

**Method:** At the review date, pull reaction and comment counts, and classify commenters into (a) former students / ex-colleagues / DSP practitioners, (b) AI-adjacent regulars, (c) neither. Compare against the V&V baseline recorded in `memory/external-comments.md` (the ese-bot short post drew 29 reactions and 2 comments at first fetch). Do not loosen the >= 8 comments threshold after the fact; if the bet needs redefining, open a new entry.

**Revisit trigger:** 7 days after posting (2026-09-03), or earlier if the post visibly stalls or takes off.

**Review by:** 2026-09-10 — backstop one week after the trigger.

**Status:** open (half-resolved 2026-08-29: the comment threshold was cleared, 17 against 8; waits for the comment authors to be classified by hand)

**Consequence if the Position holds:** the provenance-scheme article, which is aimed at the *other* audience, should not assume this feed will carry it; and DSP-native material is worth continuing here rather than treating the site as a one-off announcement.

### [2026-06-08] Louder / conversational register breaks the V&V arc's narrow-distribution cluster

**Position (provisional):** The previous four cross-posts in the V&V arc family produced a tight cluster of low-engagement outcomes under the modesty register (verification-workflow 628 imp / 0 comments / 1 save; the-model-is-not-the-grader 1,250 / 0 / 1; the-work-is-splitting 1,650 / 1 / 1; senior-developers-trust-ai-less the only broad outlier at 8,521 / 0 / 0). The 2026-06-08 cross-post of `ai-review-is-plausibility-review` injects noise: louder / conversational register, "we" first-person, no explicit frame line, closing imperative instead of an open question, single-paragraph block. **Prediction:** reach ≥1,000 impressions (back to the model-not-grader baseline or higher) AND ≥1 comment within 7 days post-publish. The bet is that the modesty register was a local minimum and the louder variant breaks distribution.

**Alternative:** The louder variant reproduces verification-workflow's reach band (~600 imp) and earns zero comments. Signal: distribution remains narrow despite the register variation, confirming that modesty register was *not* the binding constraint — topic, arc-saturation, or audience-filtering is dominant. Or louder variant underperforms baseline on reach (rare expectation) and on comments (expected given the closing imperative is not a question), signalling that register matters in the wrong direction and the modesty register was actually helping the audience that does engage.

**Method:** LinkedIn analytics 5 to 7 days post-publish for short feed post URN `7469630799009574912`. Compare on three axes against the verification-workflow baseline (628 imp / 0 comments / 0 reposts / 1 save / CTR 1.9%): (1) reach, (2) comments, (3) saves. Apply the four decision rules in `memory/external-comments.md` 2026-06-08 entry verbatim, do not loosen them at read-in time. Confounds acknowledged: multiple levers changed at once (hook + register + CTA + first-person + paragraph format), so the result diagnoses the bundle, not any single lever. The follow-on draft after this read-in should isolate one lever, not all of them.

**Revisit trigger:** 2026-06-15 reception-checkpoint export from LinkedIn analytics for post `7469630799009574912` (the short feed post).

**Review by:** 2026-06-22 — backstop one week after the reception-checkpoint trigger fires.

**Domain:** LinkedIn cross-post strategy, register calibration, V&V arc reception
**Status:** **dormant** (2026-08-27) — awaiting data only the owner can pull.

**Dormancy note (2026-08-27, `/curate`):** the `2026-06-15` trigger never fired and `Review by:
2026-06-22` is **66 days past**. Nothing about the bet has been decided; the analytics export for
URN `7469630799009574912` was simply never taken, and LinkedIn's per-post impression and save
figures are visible only to the account owner, so no agent can close this. Marked dormant rather
than left overdue so it stops reading as an unattended deadline on every session start.

**Method is unchanged and must not be loosened** — the three axes and the four decision rules in
`memory/external-comments.md` (2026-06-08 entry) still apply verbatim. One caveat for whoever
reads it in: the window in the Method was 5 to 7 days post-publish, and the numbers now are
lifetime figures for a post nearly three months old. Reach will have accumulated, so a comparison
against the 628-impression baseline (also lifetime by now) is the only honest one; do not read a
late lifetime number as if it were a 7-day number. If that makes the comparison unusable, close
this entry as **unresolved for want of evidence** and open a fresh bet on a future post rather
than reinterpreting this one.

**To resolve:** open the post's analytics, record impressions / comments / reposts / saves, apply
the four rules, then move to `## Resolved` with the outcome. Related: the new
[2026-08-27] entry bets on a *different* audience for a DSP-native post, and its commenter
classification would be more informative if this one is settled first.

---

### [2026-05-18] First inversion trigger fires within 12 months

**Position (provisional):** dev.jeroenveen.nl is in deliberate mid-drift toward AE-method-leading positioning (see `project_inversion_plan.md` in auto-memory). Three candidate inversion triggers are named: (1) critical mass of AE-pattern articles at the AE site, (2) ovr.news launch needing a clean personal-site point-of-reference, (3) external use of "augmented engineering" returning to Jeroen and sticking. **At least one will fire within 12 months of today, i.e. by 2027-05-18.**

**Alternative:** None of the three triggers fire. The drift continues passively but no inflection point arrives. Signal: no critical mass of AE patterns published at the AE site; ovr.news pushed beyond 12 months; no external "augmented engineering" return. Site stays as "dev projects + writing" without the inversion forcing itself.

**Method:** Quarterly check at 2026-08-18, 2026-11-18, 2027-02-18, 2027-05-18. Each check asks: did any trigger fire? What's closest? If by 2027-05-18 no trigger has fired, Position is refuted and the inversion plan needs revisiting — maybe a fourth trigger is needed; maybe the positioning model itself needs revision.

**Revisit trigger:** Any of: (1) AE site publishes its 5th-or-later named pattern; (2) ovr.news has a public surface; (3) someone uses "augmented engineering" in writing about Jeroen's work or back at him; (4) quarterly calendar checkpoints above.

**Review by:** 2027-05-18 — long-horizon backstop.

**Domain:** Site strategy, AE positioning, inversion plan
**Status:** open (low priority, calendar-paced)

---

## Resolved

### [2026-05-18] The V&V arc closer is a methods piece grounded in own work

**Outcome (2026-06-01):** Position validated by the drafting choices made over the following two weeks. Both drafts in the V&V arc closer slot are methods pieces grounded in own work: `two-reviews-missed-what-reproduction-caught.md` (the driven-pendulum Reproduce-Don't-Assess case, already at READY status by 2026-05-19) and `cross-model-review.md` (the multi-pass review pattern, touched up to first-pass prose 2026-06-01 with the senior-trust empirical case as anchor). Neither candidate is the wrong-shape attempts that triggered the original entry (`ai-productivity-software-bias` and `who-runs-the-drc`). The arc-shape constraint is now an active criterion in the drafting pool, not a re-litigated question. Closing the entry; the resolution of *which* methods piece ships first is downstream and depends on the verification-is-a-workflow-problem reception data.

**Larger lesson logged:** When a hypothesis bets on a future drafting direction, the resolution signal is the drafts themselves, not the published artifact. If the drafts being produced match the bet's predicted shape, the position is validated even before publish-time data lands. This is the logbook function of the hypothesis log (per the 2026-06-01 user / blog + logbook memory): hypotheses about drafting direction get resolved on the drafting record, not on reception.

---

### [2026-05-12] Post-2 (senior-trust) reception will not be successfully claimed by conservatives as anti-adoption ammunition

**Outcome (2026-05-21, t+9 days post-publish, LinkedIn analytics + comment-thread review):** Position holds, weakly. The misread frame did not materialise in observable reception. Specifically: 0 reposts on the short post against 8,521 impressions (the post was not picked up to reframe in either direction); 1 comment (AI Transfer Lab, sharpening the on-frame "experience as pattern library for plausible-but-wrong" axis; no anti-adoption framing in the thread); the predicted "seniors are slow adopters" pushback never surfaced. Engagement rate 0.20% (the broad reach diluted to a thin profile). The thin engagement means the right framing is *no evidence of misread amplification* rather than *Position robustly confirmed by lots of on-frame engagement* — a more robust confirmation would have required more comments engaging with the validation-cost framing specifically. The reach went broad enough to escape the HAN bubble but didn't generate enough reception to fully stress-test the frame.

**Larger lesson logged:** Conservative-misread risk on counter-intuitive framing observations was likely overestimated at publish time. The post-publish framing-risk note (added 2026-05-12 to the `external-comments.md` publish entry) cautioned against breaking frame mid-arc to inoculate against the misread; that caution turned out to be unneeded — the misread didn't materialise. Worth noting for future arc-position drafting: don't pre-emptively defend against misreads that haven't shown signal of materialising; the defensive register costs more than the speculative misread it tries to head off.

---

### [2026-05-18] Post-3 reframe holds: descriptive AE-definitional shape lands cleaner than the literature-bias shape

**Outcome (2026-05-18, same-day pull after publish):** Refuted at the arc level. The reframe correctly pointed away from literature-bias complaint and toward practitioner observation, and the three-platform comparative (`who-runs-the-drc`) shipped that day. Within roughly two hours of publishing, the deeper diagnosis surfaced: the article is doing AE-cross-domain work, not V&V arc closure. Post 2 promised the survey/research asymmetry in non-software domains; the published article delivered a platform-architecture comparison in non-software AI. Same domain, different topic. The piece pre-empted the methods pieces that should be the V&V arc closer (Reproduce-Don't-Assess, OPAL's layered verification, the assertion patterns used in own work). Pulled the same day. Article body, draft, verification record, and cover image retained for potential recast as an AE-cross-domain piece in a sibling arc. The article never reached LinkedIn cross-post; lived on the site for about two hours, zero known external readers.

**Larger lesson logged:** When substituting a draft for an arc position, audit against the arc's *promised topic* (from prior posts' forward-looks), not just against the draft's own merits. The substitution attempt (`who-runs-the-drc` for `ai-productivity-software-bias`) seemed better in isolation because the new draft was concrete and well-argued; it was actually worse for the arc because Post 2 had promised one specific follow-on topic (survey-data asymmetry) and the substitute delivered a different topic (platform architecture). Both involve hardware; only one is a V&V arc continuation. Both candidate post-3 drafts (`ai-productivity-software-bias` shelved; `who-runs-the-drc` pulled) are now off the V&V arc track.
