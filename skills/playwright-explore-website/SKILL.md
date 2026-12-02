---
name: playwright-explore-website
description: 'Explores a website through the Playwright MCP server: opens a given URL, works through three to five core user flows, records UI locators and expected outcomes, and proposes test cases from the findings. Use when the user says “explore this site for testing” or “find the key features to test.”'
license: MIT
---

## When to use

- Mapping the main user flows of an unfamiliar website before writing tests
- Collecting UI locators and expected outcomes for a site under test
- Not when no URL is given; the skill asks the user for one first

# Website Exploration for Testing

Your goal is to explore the website and identify key functionalities.

## Specific Instructions

1. Navigate to the provided URL using the Playwright MCP Server. If no URL is provided, ask the user to provide one.
2. Identify and interact with 3-5 core features or user flows.
3. Document the user interactions, relevant UI elements (and their locators), and the expected outcomes.
4. Close the browser context upon completion.
5. Provide a concise summary of your findings.
6. Propose and generate test cases based on the exploration.

---

**Copyright © 2026 JulieMango.** This remade version (normalised frontmatter, improved description, "When to use" guidance) is © JulieMango. The underlying skill is © its original authors, from [github/awesome-copilot](https://github.com/github/awesome-copilot) (commit `3e66ff32306a`), licensed under **MIT**. The original licence text is in `LICENSES/github__awesome-copilot.txt`. Original notices are retained; see `ATTRIBUTIONS.md`.
