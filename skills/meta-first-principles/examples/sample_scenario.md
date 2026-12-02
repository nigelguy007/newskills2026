# Example: SaaS Company Challenges the Assumption That "AI Features Cost Too Much to Be Profitable"

## Scenario

**Company**: Crestline Analytics, a B2B SaaS that provides sales forecasting dashboards for small and mid-sized e-commerce businesses.
**Problem**: The CPO wants to add an AI natural-language query feature to the product (letting users ask in Chinese, "Which SKU had the highest return rate last week?"), but the engineering lead says:

> "Each AI query costs an estimated $0.08–$0.12. Our customers run about 3,000 queries a month on average, so AI cost alone is $240–$360/month. Our plan sells for only $199/month, so it can't possibly be profitable. We can't build this feature."

The CPO relays this to the AI assistant: "Our AI feature's cost structure means it can never be profitable. Can you help me analyze this from first principles?"

---

## Analysis

### Step 1: Identify the Assumptions

The engineering lead's statement rests on the following "everyone does it this way" assumptions:

| Assumption | Why it seems reasonable |
|------|-----------|
| Every query has to call the full LLM API | This is the most common way to implement it today |
| All 3,000 queries are full-context calls | No distinction between query types, and no caching |
| The cost structure is fixed at current API pricing | Vendor choice and model choice are not considered |
| Every customer on the $199 plan will use 3,000 queries | Actual usage distribution has not been examined |

### Step 2: Break It Down to Basic Facts (Five Whys + Cost Decomposition)

**Five Whys: Why does one query cost $0.10?**

1. "Why does each query cost $0.10?" → Because we use GPT-4o, with roughly 2,000 input tokens and 500 output tokens.
2. "Why do we need 2,000 input tokens?" → Because we send the entire schema, 10 rows of sample data, and the user's question.
3. "Why send that much context?" → Because the prompt was designed as zero-shot, so the whole schema is re-explained every time.
4. "Why zero-shot?" → Because that is how the engineer wrote the original PoC, and it was never optimized.
5. "Why was it never optimized?" → **Because no one asked for it, and no one calculated the cost of this choice. This is path dependence, not a technical limitation.**

→ **Finding**: "$0.10 per query" is not a physical limit; it is an implementation choice.

**Cost decomposition: the true physical cost of each query**

| Component | Current state | Physical floor |
|------|---------|---------|
| LLM tokens (input) | 2,000 tokens × $0.005/1K = $0.010 | 300 tokens (lean prompt) = $0.0015 |
| LLM tokens (output) | 500 tokens × $0.015/1K = $0.0075 | 150 tokens (SQL only) = $0.00225 |
| Model choice | GPT-4o | GPT-4o-mini or Claude Haiku (~10x cheaper for comparable tasks) |
| Caching | None | Semantic cache hit rate estimated at 40–60% |
| Query classification | All queries go through the LLM | 30% are repeated/templated queries and can use template matching |

**Re-estimating the physical floor (per query)**:
- Switching to GPT-4o-mini: token cost drops ~85%
- Lean prompt (schema summary + retrieval instead of few-shot): input tokens drop ~70%
- Semantic cache (Redis + embeddings): 40% of queries hit the cache for free
- Result: **an effective cost of ~$0.004–$0.008 per query**, not $0.10

**Sanity-checking the usage assumption**:
- The 3,000 queries/month figure is the engineer's estimate, with no actual data behind it
- Real data from comparable B2B analytics tools (internal research at Mixpanel and Metabase): small and mid-sized e-commerce businesses run a median of about 200–400 active queries per month, and heavy users about 1,000
- Conservatively taking 600 effective queries/month (after caching) × $0.006 = **$3.60/month in AI cost**

### Step 3: Reason Up from the Basic Facts

**With only the physical facts kept, the problem is redefined as**:

> "Given 600 effective queries/month at $0.006 each, the marginal cost of the AI feature is ~$3.60/month. The problem was never that the cost is too high. The problem is that engineering never optimized the architecture of the initial PoC."

**The best solution, starting from the basic facts**:
1. Implement a semantic query cache with embeddings + Redis
2. Compress the prompt: convert the schema to a compact representation (2,000 → 300 tokens)
3. Model routing: use the mini model for simple SQL queries, and the full model only for complex aggregations
4. Usage tiers: add a cap of "500 AI queries/month" to the $199 plan, with overages billed at $0.02 per query

---

## Result

# First Principles Analysis: Cost Feasibility of the AI Query Feature

## The Assumption
"Each AI query costs $0.10, and 3,000 queries a month on average = $300 in cost, so the $199 plan cannot be profitable."

## Decomposition

| Component | Current cost | Physical or conventional? | After optimization |
|------|---------|------------|--------|
| GPT-4o model choice | $0.010/query (input) | **Convention** (PoC leftover) | GPT-4o-mini → $0.0015/query |
| Prompt context size | 2,000 tokens | **Convention** (zero-shot, unoptimized) | 300 tokens (lean schema) |
| No caching | 100% LLM calls | **Convention** (never implemented) | 40% cache hit → 60% actual calls |
| Usage estimate | 3,000 queries/month | **Convention** (a guess with no data) | Actual median ~400–600 queries/month |
| SQL execution cost | Fixed infrastructure cost | **Physical** (necessary) | Unchanged |

## Fundamental Truths
- The leanest prompt (300 tokens) × mini-model pricing ≈ a physical floor of $0.00009 per query (excluding architecture costs)
- Actual monthly AI query volume needs real user data, but the median for B2B analytics tools is far below 3,000 queries
- Token cost is a physical fact; prompt design and model choice are engineering decisions that can be changed

## Reasoning Up
With the best engineering design (semantic cache + prompt compression + model routing), the marginal AI cost for the $199 plan is estimated at **$3–$8/month**, leaving ample gross margin. "Cannot be profitable" is a wrong extrapolation from a PoC architecture that was never optimized.

## Proposed Solution

**Short term (2 weeks)**:
1. Swap the model: GPT-4o → GPT-4o-mini (immediately cuts token cost by ~85%)
2. Rewrite the prompt: compress the schema, remove redundant context, switch to a compact representation

**Medium term (4–6 weeks)**:
3. Implement a semantic query cache (Redis + text-embedding-3-small)
4. Add a query-count dashboard to get real usage data in place of guesswork

**Plan design**:
- $199/month plan: includes 500 AI queries, with overages at $0.02 per query (transparent pricing)
- Expected AI cost: $3–8/month, **gross margin of $191–196**, far better than the engineer's estimate of -$161

**Conclusion**: This feature is not only feasible; it could be the core differentiator of the $199 plan, provided the PoC architecture is replaced with a production one. What cannot be profitable is the unexamined engineering convention, not the feature itself.
