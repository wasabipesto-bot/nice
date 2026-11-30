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
