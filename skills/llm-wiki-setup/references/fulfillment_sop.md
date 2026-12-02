# Post-Earnings Fulfillment Review SOP

> Use only when the user's CLAUDE.md has enabled the "review" dimension (interview question 7).
> This is the biggest difference between an LLM Wiki and a generic knowledge base. A generic version compounds knowledge accumulation; this one compounds **judgment calibration**:
> bet → fulfillment → calibration is the most convincing evidence of compounding in the vault.

## Trigger
A ticker previously had a pre-earnings call in the wiki, and that period's earnings have now been released.

## Steps
1. **Pull the real earnings report** (**never make it up from training memory**, since earnings often come after the knowledge cutoff): use multiple channels to get core financials / segment margins / the earnings call / the gap versus expectations / peers. Every number carries a primary-source citation (official filing / transcript) and is cross-verified against at least 2 sources.
2. **Create the review page**: `synthesis/<ticker>-<period>-results.md`. Do not reuse the pre-earnings page.
3. **Reconcile (the core step)**: check each prediction one by one, layered by **direction / mechanism / threshold**, and mark each as ✅ verified / ⚠️ deviated / ❌ falsified. **Quotes of the original prediction must include line numbers** (being able to click back to it on the spot proves this is not hindsight).
4. **Backfill**: append a post-earnings entry to the ticker's point-in-time view; append a datapoint to the analyst track record (marked Pending; do not call a medium- or long-term win or loss early).

## Analyst backtesting: use the existing skill, don't rebuild it
If the user has enabled the `analysts/` layer, **use the `analyst-track-record` skill** to backtest an analyst's historical accuracy (two dimensions: directional alpha + analysis quality, with a validated script). Don't write your own hit-rate algorithm. It has already hit pitfalls you won't think of (same-day dedup, benchmark alpha vs absolute return, sample-size warnings).

## Iron rules
- **Right direction ≠ precise hit**: honestly acknowledge threshold deviations and identify which judgment framework was validated and which was falsified. This holds up under sophisticated buy-side questioning far better than "fortune-telling accuracy". Pretending to a "precise hit" will get you cornered on the spot by a fund manager.
- **Falsification must be marked**: state "what result would falsify the original call" (if you bet on a decline, a big rally means you were wrong). Otherwise it is an unfalsifiable "right whatever happens".
- **n=1 ≠ statistical proof of alpha**: a single ticker with a single fulfillment is a demonstration of a closed methodological loop. Label it clearly and don't claim statistical significance.
- **Register**: let the data and the reconciliation table speak for themselves. Do not hammer conclusions in with phrases like "precise hit / hard evidence" or parallel constructions like "X is A, Y is B".
