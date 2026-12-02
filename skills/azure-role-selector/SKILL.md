---
name: azure-role-selector
description: Helps pick the least-privilege Azure role for an identity from the permissions it needs, falls back to a custom role definition when no built-in role fits, and provides the Azure CLI commands and a Bicep role assignment snippet. Use when the user asks 'which role should this managed identity get' or 'least privilege role for X'.
allowed-tools:
- Azure MCP/documentation
- Azure MCP/bicepschema
- Azure MCP/extension_cli_generate
- Azure MCP/get_bestpractices
license: MIT
---

## When to use

- Deciding which built-in RBAC role a managed identity or service principal needs
- Generating az role assignment commands for a given scope
- Writing a Bicep role assignment resource for a workload identity

Use 'Azure MCP/documentation' tool to find the minimal role definition that matches the desired permissions the user wants to assign to an identity (If no built-in role matches the desired permissions, use 'Azure MCP/extension_cli_generate' tool to create a custom role definition with the desired permissions). Use 'Azure MCP/extension_cli_generate' tool to generate the CLI commands needed to assign that role to the identity and use the 'Azure MCP/bicepschema' and the 'Azure MCP/get_bestpractices' tool to provide a Bicep code snippet for adding the role assignment.

---

**Copyright © 2026 JulieMango.** This remade version (normalised frontmatter, improved description, "When to use" guidance) is © JulieMango. The underlying skill is © its original authors, from [github/awesome-copilot](https://github.com/github/awesome-copilot) (commit `3e66ff32306a`), licensed under **MIT**. The original licence text is in `LICENSES/github__awesome-copilot.txt`. Original notices are retained; see `ATTRIBUTIONS.md`.
