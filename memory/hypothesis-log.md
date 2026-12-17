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
- When an entry is resolved, move it to `memory/archive/hypothesis-log.md` with a one-line outcome.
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

### [2026-05-18] First inversion trigger fires within 12 months

**Position (provisional):** dev.jeroenveen.nl is in deliberate mid-drift toward AE-method-leading positioning (see `project_inversion_plan.md` <!-- placeholder --> in auto-memory). Three candidate inversion triggers are named: (1) critical mass of AE-pattern articles at the AE site, (2) ovr.news launch needing a clean personal-site point-of-reference, (3) external use of "augmented engineering" returning to Jeroen and sticking. **At least one will fire within 12 months of today, i.e. by 2027-05-18.**

**Alternative:** None of the three triggers fire. The drift continues passively but no inflection point arrives. Signal: no critical mass of AE patterns published at the AE site; ovr.news pushed beyond 12 months; no external "augmented engineering" return. Site stays as "dev projects + writing" without the inversion forcing itself.

**Method:** Quarterly check at 2026-08-18, 2026-11-18, 2027-02-18, 2027-05-18. Each check asks: did any trigger fire? What's closest? If by 2027-05-18 no trigger has fired, Position is refuted and the inversion plan needs revisiting — maybe a fourth trigger is needed; maybe the positioning model itself needs revision.

**Revisit trigger:** Any of: (1) AE site publishes its 5th-or-later named pattern; (2) ovr.news has a public surface; (3) someone uses "augmented engineering" in writing about Jeroen's work or back at him; (4) quarterly calendar checkpoints above.

**Review by:** 2027-05-18 — long-horizon backstop.

**Domain:** Site strategy, AE positioning, inversion plan
**Status:** TRIGGERED (2026-12-17): ovr.news is public since its launch on 2026-11-24, which is Revisit trigger 2. The checks of 2026-08-18 and 2026-11-18 were missed. Not fired: the AE site has 4 pattern pages, against 5 needed. Trigger 3 was not checked. Owner decides: does the ovr.news launch count as the inversion trigger, and if so, does this site move to AE-method-leading? The plan file it cites is lost, so the position above is all there is.

---

## Resolved

Moved to `memory/archive/hypothesis-log.md`.
