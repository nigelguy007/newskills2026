---
name: playwright-generate-test
description: Generates a Playwright TypeScript test from a scenario by running each step through the Playwright MCP server first, saving the file in the tests folder, then running it and iterating until it passes. Use when the user says “generate a Playwright test for this scenario” or “turn this flow into a test.”
license: MIT
---

## When to use

- Turning a described user scenario into a passing @playwright/test file
- Recording a flow through MCP browser steps before writing test code
- Not for writing test code from a scenario alone; the steps run first

# Test Generation with Playwright MCP

Your goal is to generate a Playwright test based on the provided scenario after completing all prescribed steps.

## Specific Instructions

- You are given a scenario, and you need to generate a playwright test for it. If the user does not provide a scenario, you will ask them to provide one.
- DO NOT generate test code prematurely or based solely on the scenario without completing all prescribed steps.
- DO run steps one by one using the tools provided by the Playwright MCP.
- Only after all steps are completed, emit a Playwright TypeScript test that uses `@playwright/test` based on message history
- Save generated test file in the tests directory
- Execute the test file and iterate until the test passes

---

**Copyright © 2026 JulieMango.** This remade version (normalised frontmatter, improved description, "When to use" guidance) is © JulieMango. The underlying skill is © its original authors, from [github/awesome-copilot](https://github.com/github/awesome-copilot) (commit `3e66ff32306a`), licensed under **MIT**. The original licence text is in `LICENSES/github__awesome-copilot.txt`. Original notices are retained; see `ATTRIBUTIONS.md`.
