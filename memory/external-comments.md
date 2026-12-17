# External Comments Log

Reactions and replies posted on LinkedIn or other external platforms. Captured here so we can revisit framing, track which threads we've engaged with, and reuse phrasings later.

Entries before 2026-08-27 are in `memory/archive/external-comments.md`.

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
