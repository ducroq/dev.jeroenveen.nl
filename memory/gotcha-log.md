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

### A publishing rule belongs to the generator, not to the folder name (2026-08-29)
**Problem**: `docs/` was called public here because it is public in dsp-workshop (Quarto renders it). Astro publishes `src/pages/` only.
**Root cause**: A fact about one repo was carried over to its neighbour.
**Fix**: Before calling a file published, look for it in `dist/` or probe the live URL.

### An issue was reported from its headline, not its comments (2026-12-17)
**Problem**: The owner was told that vmodel.eu #163 still hurt students. A comment on the issue said its main part (rule-based findings) was fixed and live a week earlier.
**Root cause**: The issue body was read, its comments were not.
**Fix**: Before reporting the state of an issue, run `gh issue view <n> --comments` and check the code.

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
| 2026-12-17 | CTA contradicted the article's own hedge (2026-05-19); coy subtitle (2026-05-19) | 1 each | `docs/writing-guide.md` Section 8 and Section 4 |
| 2026-12-17 | Voice turned argumentative when the system could not be shown (2026-05-19) | 1 | `docs/writing-guide.md` Section 6 (table) |
| 2026-12-17 | Owner's own design idea treated as one option on a menu (2026-05-20); rename that broke a name family (2026-06-01) | 1 each | `docs/writing-guide.md` Section 9 |
| 2026-12-17 | LinkedIn: slug locked at first draft (2026-06-08), US spelling forced (2026-06-08), image cached by URL (2026-08-27); Quarto ignores the site image (2026-08-27) | 2, 1, 1, 1 | `docs/workflows/adding-an-article.md`, LinkedIn cross-post |
| 2026-12-17 | Checks that passed with nothing to check | 1 | header of `scripts/verify-state.sh` |
| 2026-06-05 | Linked repo was private; slug form did not match the arc | 1 each | `docs/workflows/adding-an-article.md` steps 11 and 2 |

## Mechanized

<!-- Findings that became a check. Occurrences counts sightings after the check went live. -->

| Date | Finding shape | Check | Status | Occurrences |
|------|---------------|-------|--------|-------------|
| 2026-12-17 | A new line of prose contains an em-dash | `scripts/verify-state.sh` emdash | live | 0 |
| 2026-12-17 | The docs name a host that does not serve the site | `scripts/verify-state.sh` hosting | live | 0 |
| 2026-12-17 | A workflow doc names a file that does not exist | `scripts/verify-state.sh` dead_refs | live | 0 |
| 2026-12-17 | What a session reads grows back after each cleanup | `scripts/verify-state.sh` read_surface | live | 0 |
