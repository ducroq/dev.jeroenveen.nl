# Grounding is not ground truth.

> **Status:** Full first draft, 2026-12-17. Awaiting the author's read, then an overnight cold re-read.
> **Arc:** candidate for post 3 of the V&V arc, a methods piece from own work.
> **Verification:** `docs/verification/grounding-is-not-ground-truth.md`.
> **Privacy:** the owner approved the Earth Charter case on 2026-12-17. The project stays unnamed: only "a project of mine".

*Subtitle:* A quotation can be real and correctly cited, and still not say what you use it for.

---

The quotation was real. It stood in the source word for word, in the paragraph we had cited, and a script had confirmed both. It still did not say what we were using it for.

In a project of mine, AI models help write a set of rules, and each rule has to rest on a passage in a public text. One of those texts is the Earth Charter. A rule about serious damage to nature cited principle 5f: "cause no serious environmental damage". It is hard to think of a better fit.

This is the whole of 5f:

> Manage the extraction and use of non-renewable resources such as minerals and fossil fuels in ways that minimize depletion and cause no serious environmental damage.

The sentence is about resources that run out. The five words we had lifted are a condition on how those are extracted and used. Cut loose, they read as a general rule about harm to nature. The Charter wrote the words, and we supplied the scope.

The script had the whole paragraph open. For every quotation it goes to the place named in the citation and looks for those words, in that order. An invented quotation fails, and so does a real one with the wrong paragraph number. It has no way to ask what the words mean where they stand, and it was never meant to. It took a reader who went through the whole sentence to see the problem.

In June I wrote here that <a href="/writing/ai-review-is-plausibility-review/">AI review is plausibility review</a>, and that the way out for citations is to make the AI verify that the source exists and "explicitly matches the text". This quotation would have passed that advice. The source existed and the text matched. I would now add a step: read the passage in full, and ask whether it says what the claim says.

The same gap sits behind the word "grounded". It usually means that a system retrieves documents and writes its answer from them, and sometimes that a second step compares the answer with those documents. Both are worth having. A model that has to point at a passage has less room to make things up.

The comparison in those products is a different test from my script's. Google's <a href="https://cloud.google.com/generative-ai-app-builder/docs/check-grounding">check grounding API</a> takes an answer and a set of reference texts, and counts a claim as grounded only if it is "wholly entailed" by them. That is a question about meaning, and with the full sentence of 5f in front of it, such a check might well have objected. I have not run one on this case.

What I notice is how the result gets described. The same page says the score serves "to indicate the overall accuracy of the response", and it calls the reference texts you supply "facts". Amazon's <a href="https://docs.aws.amazon.com/bedrock/latest/userguide/guardrails-contextual-grounding-check.html">version</a> "checks if the model response is factually accurate based on the source and is grounded in the source". Read quickly, both promise accuracy. Read in full, both promise agreement with whatever was put in.

So one word covers separate questions. Does the passage exist? Does it support the claim, read in full? Is the passage itself right? My script answered the first. An entailment check works on the second. For the third, take a datasheet that has been superseded: an answer drawn from the old revision can be perfectly grounded and wrong for the part on your bench. Other documents in the collection may expose the conflict. If they don't, nothing in the comparison will.

My case never got past the second question, and people were getting that one wrong long before AI did. Scott Mogull's 2017 <a href="https://doi.org/10.1371/journal.pone.0184727">review of quotation accuracy</a> in medical journals estimated that 14.5% of cited statements, about one in seven, did not match their source. Most of those were major errors, where the source failed to support the statement, had nothing to do with it, or contradicted it. Search engines that cite have the problem too. When Nelson Liu and colleagues had people <a href="https://arxiv.org/abs/2304.09848">check four of them</a> in 2023, about three quarters of the citations supported their sentence. Those were early products and I would not carry the number over to today's.

There is a further risk, which my script happened to avoid. It went back to the source. A check that is handed only the retrieved passages sees what the retrieval step picked, so if the sentence that changes the meaning was left behind, nothing tells the check that it is gone.

This is why I keep the older term next to the newer one. Ground truth is evidence that does not depend on the thing being tested: a measurement, or a calculation redone from its inputs. Grounding ties an answer to a text. Whether the text bears the answer out, and whether the text is right, are still open at that point.

The first of those can be a small piece of work. Show the complete sentence next to every quotation, with the sentences around it, and have a reader, human or model, who did not pick the passage say whether it supports the claim. For 5f that takes less than a minute. Whether the source is right takes longer, and for that you have to leave the documents.

When your system reports that an answer is grounded, what did it compare with what?

---

## Sources block (for the `.astro` version)

- Amazon Web Services. *Use contextual grounding check to filter hallucinations in responses.* Amazon Bedrock User Guide. https://docs.aws.amazon.com/bedrock/latest/userguide/guardrails-contextual-grounding-check.html
- Earth Charter International. *The Earth Charter*, principle 5f. https://earthcharter.org/read-the-earth-charter/ecological-integrity/
- Google Cloud. *Check grounding with RAG.* https://cloud.google.com/generative-ai-app-builder/docs/check-grounding
- Liu, N. F., Zhang, T., & Liang, P. (2023). *Evaluating Verifiability in Generative Search Engines.* https://arxiv.org/abs/2304.09848
- Mogull, S. A. (2017). *Accuracy of cited "facts" in medical research articles.* PLOS ONE, 12(9), e0184727. https://doi.org/10.1371/journal.pone.0184727

## Notes for the author's read

- **Title:** it has the same shape as "Agreement is not verification." A different option: *The quotation was real. The meaning was not.*
- **Left out on purpose:** the Lakoff and Johnson layer from the stub. The glossary entry **Grounding** has it, and it needs its own piece.
- **LeapSpace is not mentioned**, so `claim-verification-is-now-a-product.md` keeps its foil.
- **It corrects the June article.** The new step (read the passage in full) is added to advice you gave there. Check that you agree with the wording.
- **Related paper:** this is one worked case of a point in your unfinished paper *The Verification Gap* (a claim can outrun correctly cited sources). The article does not mention or link it.
- **No figure.** Cover: the default title card.
- **Before publishing:** recheck the vendor pages, because their wording changes.
