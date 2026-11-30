# Outside consultation, 2026-11-30: a second opinion from another lab (failed twice; no answer yet)

- **Model:** `google/gemini-4-neon` through OpenRouter ($3 / $15 per million tokens), the next non-Anthropic model after
  GPT-6.2 Astra on the benchmarks looked up the same morning (see `2026-11-30-fresh-eyes.md`), chosen because it is a
  different lab from the first advisor.
- **Asked** (`2026-11-30-second-opinion.prompt.txt`): the problem and the search as before, the closed list extended with
  what the first advisor proposed and withdrew today and with the join's real structure, then: up to four new
  directions, the weakest premise, and one untested mechanism for the two-missing deficit.
- **What happened:** two attempts, no answer text from either. The model spent its whole output allowance on hidden
  reasoning (24,000 of 24,000 tokens with effort "high"; then 22,000 of 22,000 although I had set a reasoning cap of
  12,000, which was not honoured) and stopped at the length limit.
- **Cost: $0.37 + $0.34 = $0.70, for nothing.** My mistake: I did not test how this model's reasoning allowance
  behaves through this gateway before sending the real question.
- **Before any third attempt:** a probe of a few cents (a trivial prompt at each effort setting) to learn what bounds
  the reasoning; then the real prompt once, with effort "medium" or "low" and a ceiling that leaves room for the
  answer. If that fails too, I drop this model and say so.

## Later the same morning (05:50–06:05 UTC): a probe, a third attempt, and what could be salvaged

- **Probe** (three trivial questions at efforts minimal, low and medium; $0.04): each answered in about 1,000 tokens.
  So the effort setting is honoured on an easy question. That told me nothing about the hard one, which I should
  have seen before spending on it.
- **Third attempt** at effort "medium" with a ceiling of 44,000 tokens: 44,000 tokens of reasoning, no answer text
  again. **$0.67.** Total for this model: **$1.38 plus $0.04 of probes, and no answer.** I am dropping it for
  open-ended questions through this gateway. If a second lab is wanted again: a short, closed question, or
  GPT-6.2 Sol / another model whose output I have seen bounded.
- **Salvage:** the responses carry the model's readable reasoning summaries (`…neon1/2/3.reasoning.txt`, 15–38 thousand
  characters). I read the third. It circled: constructions n = (a·b^L + c)/q (the rational-type family closed
  on 11-18 and 11-25); carry-free forms (it reached the same sparsity obstruction as our notes); a bottom-up digit
  tree (the search as it is); an "unconditional exponential upper bound" on the count from the tree's branching
  factor (true and weak); and **moving the boundary between the top and the bottom of n by 2–3 bits instead of
  whole digits** at base 64. The last is the only item not already priced: the shape study chose depths in whole
  digits. My estimate: the cost is smooth around the chosen shape, so a fractional step is worth a few percent
  at most; noted as a small rider, not a lead.
- **Net of the second opinion: no new direction.**

