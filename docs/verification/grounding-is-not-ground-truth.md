# Verification record: *Grounding is not ground truth.*

**Article**: `drafts/grounding-is-not-ground-truth.md` (first draft, not published)
**Last verified**: 2026-12-17
**Method**: Step 0 + Steps 4 to 6 of the [agent-ready-papers checklist](https://github.com/ducroq/agent-ready-papers/blob/master/templates/anti-hallucination.md). Tiers map to wording per `docs/writing-guide.md` Section 7.
**Privacy**: the case comes from a private project. The article names only the Earth Charter. Owner's approval: 2026-12-17.

| # | Claim | Source read | Tier |
|---|---|---|---|
| 1 | The full text of principle 5f | earthcharter.org, "Ecological Integrity" page, fetched 2026-12-17 | ESTABLISHED |
| 2 | The script looks in the cited paragraph for the exact words; a wrong paragraph or an altered quotation fails | Script read, and its matching rule replayed on the Charter text, 2026-12-17: 5f passes, 6a fails, the quotation without "serious" fails | ESTABLISHED |
| 3 | The quotation backed a rule about serious damage to nature | The project's own notes, read 2026-12-17 | ESTABLISHED |
| 4 | The check had passed while the quotation was in use, and a reader of the whole sentence caught it | Own project, by message from a working session. No earlier version to check | SUPPORTED, second hand |
| 5 | Google: "wholly entailed"; the score serves "to indicate the overall accuracy of the response"; the reference texts are "called facts" | Google Cloud, check grounding page, fetched 2026-12-17 | ESTABLISHED |
| 6 | Amazon: "checks if the model response is factually accurate based on the source and is grounded in the source" | Amazon Bedrock User Guide, fetched 2026-12-17 | ESTABLISHED |
| 7 | About three quarters of citations supported their sentence; four engines; judged by people; 2023 | arXiv 2304.09848, abstract only: "only 74.5% of citations support their associated sentence", "human evaluation", "four popular generative search engines" | SUPPORTED: abstract read, not the full paper |
| 8 | The June article advised verifying that the source exists and "explicitly matches the text" | `src/pages/writing/ai-review-is-plausibility-review.astro` | ESTABLISHED |
| 9 | 14.5% of cited statements in medical journals did not match their source; most were major errors | Mogull 2017, abstract and results at PLOS ONE, read 2026-12-17: 14.5% (95% CI 10.5 to 18.6%), major 64.8% | ESTABLISHED for research articles in medical journals; a recalculation, so "estimated" |

**Reasoned, not measured:** that an entailment check might have objected to 5f (the article says none was run); the risk of a check that sees only retrieved passages; the datasheet, which is hypothetical.

**Review:** one cold review of the first draft, 2026-12-17, by a fresh session of the same model family. It found that the draft blamed the wrong cause and clipped a quotation of its own. Both are fixed. The rewritten text has not been reviewed.

**Open before publishing:** the author confirms claim 4; a review by a different model (step 10 of the workflow); the vendor pages are read again.
