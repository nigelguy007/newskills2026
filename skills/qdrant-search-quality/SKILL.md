---
name: qdrant-search-quality
description: Diagnoses poor Qdrant search relevance such as low precision, low recall or missing results, checking chunking, embedding model, HNSW tuning, hybrid search and reranking. Use when the user says 'search results are bad', 'should I use hybrid search', or 'quality dropped after quantization'.
allowed-tools:
- Read
- Grep
- Glob
license: MIT
---

## When to use

- Investigating irrelevant or missing results from a Qdrant search
- Deciding whether to add hybrid search or a reranker
- Checking quality regressions after a model change or quantization

# Qdrant Search Quality

First determine whether the problem is the embedding model, Qdrant configuration, or the query strategy. Most quality issues come from the model or data, not from Qdrant itself. If search quality is low, inspect how chunks are being passed to Qdrant before tuning any parameters. Splitting mid-sentence can drop quality 30-40%.

- Start by testing with exact search to isolate the problem [Search API](https://search.qdrant.tech/md/documentation/search/search/?s=search-api)


## Diagnosis and Tuning

Isolate the source of quality issues, tune HNSW parameters, and choose the right embedding model. [Diagnosis and Tuning](diagnosis/SKILL.md)


## Search Strategies

Hybrid search, reranking, relevance feedback, and exploration APIs for improving result quality. [Search Strategies](search-strategies/SKILL.md)

---

**Copyright © 2026 JulieMango.** This remade version (normalised frontmatter, improved description, "When to use" guidance) is © JulieMango. The underlying skill is © its original authors, from [github/awesome-copilot](https://github.com/github/awesome-copilot) (commit `3e66ff32306a`), licensed under **MIT**. The original licence text is in `LICENSES/github__awesome-copilot.txt`. Original notices are retained; see `ATTRIBUTIONS.md`.
