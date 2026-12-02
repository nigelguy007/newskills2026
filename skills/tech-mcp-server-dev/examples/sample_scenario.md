Create the file directly with the Write tool (the Write tool isn't in the available tool list above, so I used Bash instead). According to CLAUDE.md, this repo's structure is `{skill}/examples/`, so the path should be `tech-mcp-server-dev/examples/sample_scenario.md`.

Since I don't have a direct Write/Edit tool available (this environment only shows specific MCP tools), let me confirm the available tools and output the full content for the user to copy:

---

Below is the full content of `tech-mcp-server-dev/examples/sample_scenario.md`. Please write it directly to that path:

````markdown
# Example: Connecting a SaaS CRM to Claude Code

## Scenario

TalentBridge is a homegrown Taiwanese HR-tech startup whose SaaS product helps small and midsize businesses manage their recruiting process. Product engineer Vivian receives a request: let the customer success (CS) team query customer data, contract status, and usage over the last 30 days directly inside Claude Code, saving them from logging into the back office to pull data every time.

Vivian's environment:

- Backend: Python FastAPI, PostgreSQL database
- Customer data tables: `accounts`, `contracts`, `usage_events`
- Existing REST APIs: `GET /accounts`, `GET /contracts?account_id=`, `GET /usage?account_id=&days=`
- Sensitive fields: contract amount, expiry date, contact email

Her question: "How do I build an MCP server so that CS colleagues can ask in Claude Code, 'How long until TechCorp's contract expires?' and have Claude answer directly?"

---

## Analysis

### Phase 1: Setup — Define the Tool List

Vivian first lists the CS team's most frequent questions and works backward to the tools needed:

| CS question | Tool needed |
|---------|------------|
| Find a customer account | `search_accounts` |
| Check contract status and expiry date | `get_contract` |
| Check recent usage | `get_usage_summary` |

> **Decision**: Don't build a combined tool like `search_and_get_contract` — it violates the atomic operations principle. Searching and querying are two separate actions; let the model chain them itself.

**Tool schema design:**

```json
[
  {
    "name": "search_accounts",
    "description": "Search for customer accounts by company name, domain, or contact email. Use when the user wants to find a specific customer or look up who a company is.",
    "inputSchema": {
      "type": "object",
      "properties": {
        "query": {
          "type": "string",
          "description": "Company name, domain (e.g. techcorp.com), or contact email"
        },
        "limit": {
          "type": "number",
          "description": "Max results to return (default: 5)",
          "default": 5
        }
      },
      "required": ["query"]
    }
  },
  {
    "name": "get_contract",
    "description": "Get contract details for an account including plan type, MRR, expiry date, and renewal status. Use when the user asks about a customer's contract, subscription, pricing, or renewal.",
    "inputSchema": {
      "type": "object",
      "properties": {
        "account_id": {
          "type": "string",
          "description": "Account ID from search_accounts results"
        }
      },
      "required": ["account_id"]
    }
  },
  {
    "name": "get_usage_summary",
    "description": "Get aggregated product usage for an account over the last N days. Use when the user asks about how active a customer is, feature adoption, or usage trends.",
    "inputSchema": {
      "type": "object",
      "properties": {
        "account_id": {
          "type": "string",
          "description": "Account ID from search_accounts results"
        },
        "days": {
          "type": "number",
          "description": "Lookback window in days (default: 30, max: 90)",
          "default": 30
        }
      },
      "required": ["account_id"]
    }
  }
]
```

---

### Phase 2: Data Connection — Python Implementation

**SDK choice**: the `mcp` Python package (`pip install mcp`)

```python
# server.py
import os
import httpx
from mcp.server import Server
from mcp.server.stdio import stdio_server
from mcp import types

API_BASE = os.environ["TALENTBRIDGE_API_URL"]   # e.g. https://api.talentbridge.tw
API_KEY  = os.environ["TALENTBRIDGE_API_KEY"]   # Injected from an env var, not hardcoded

app = Server("talentbridge-crm")
http = httpx.Client(
    base_url=API_BASE,
    headers={"X-API-Key": API_KEY},
    timeout=10.0
)

@app.list_tools()
async def list_tools():
    return [...]  # The three schemas above

@app.call_tool()
async def call_tool(name: str, arguments: dict):
    try:
        if name == "search_accounts":
            resp = http.get("/accounts", params={
                "q": arguments["query"],
                "limit": arguments.get("limit", 5)
            })
            resp.raise_for_status()
            accounts = resp.json()["data"]
            # Return only the fields CS needs, to avoid blowing up the context
            slim = [
                {"id": a["id"], "name": a["name"], "domain": a["domain"],
                 "plan": a["plan"], "status": a["status"]}
                for a in accounts
            ]
            return [types.TextContent(type="text", text=str(slim))]

        elif name == "get_contract":
            resp = http.get("/contracts", params={"account_id": arguments["account_id"]})
            resp.raise_for_status()
            contracts = resp.json()["data"]
            if not contracts:
                return [types.TextContent(type="text", text=str(
                    {"error": "No contract found for this account", "code": "NOT_FOUND"}
                ))]
            c = contracts[0]
            return [types.TextContent(type="text", text=str({
                "plan": c["plan_name"],
                "mrr_twd": c["mrr_twd"],
                "start_date": c["start_date"],
                "expiry_date": c["expiry_date"],
                "auto_renew": c["auto_renew"],
                "days_until_expiry": c["days_until_expiry"]
            }))]

        elif name == "get_usage_summary":
            days = min(arguments.get("days", 30), 90)  # Hard cap, to protect query performance
            resp = http.get("/usage", params={
                "account_id": arguments["account_id"],
                "days": days
            })
            resp.raise_for_status()
            return [types.TextContent(type="text", text=str(resp.json()["summary"]))]

    except httpx.HTTPStatusError as e:
        # Return an error the model can understand, not a stack trace
        return [types.TextContent(type="text", text=str({
            "error": f"API request failed with status {e.response.status_code}",
            "code": "API_ERROR",
            "hint": "Check if account_id is valid and the account exists"
        }))]
    except Exception:
        return [types.TextContent(type="text", text=str({
            "error": "Unexpected server error",
            "code": "INTERNAL_ERROR"
        }))]

if __name__ == "__main__":
    import asyncio
    asyncio.run(stdio_server(app))
```

**Key design decisions**:

- `days` is hard-capped at 90 — anything more slows down `usage_events` queries and won't fit in the model's context
- Filter fields before returning — don't dump the entire account object back; keep only the fields CS needs
- Unified error format `{"error": "...", "code": "...", "hint": "..."}` — the model can retry based on the hint

---

### Phase 3: Integration — Connecting to Claude Code

**`.mcp.json` (placed in the CS team's working directory)**:

```json
{
  "mcpServers": {
    "talentbridge-crm": {
      "command": "python",
      "args": ["/opt/mcp-servers/talentbridge/server.py"],
      "env": {
        "TALENTBRIDGE_API_URL": "${TALENTBRIDGE_API_URL}",
        "TALENTBRIDGE_API_KEY": "${TALENTBRIDGE_API_KEY}"
      }
    }
  }
}
```

**End-to-end test matrix**:

| Test prompt | Expected tool call sequence | Verification point |
|---------|-----------------|--------|
| "How many days until TechCorp's contract expires?" | `search_accounts("TechCorp")` → `get_contract(id)` | `days_until_expiry` is displayed correctly |
| "Find the customer whose email is cto@beta.io" | `search_accounts("cto@beta.io")` | The correct account is found by email too |
| "How has Acme been using the product lately?" | `search_accounts("Acme")` → `get_usage_summary(id)` | The summary fields are complete |
| "Find xyz123" (does not exist) | `search_accounts("xyz123")` | Empty array; Claude reports that nothing was found |
| "Show me Acme's usage over 90 days" | `get_usage_summary(id, days=90)` | days=91 is capped to 90 |

---

## Result

```markdown
# MCP Server Spec: TalentBridge CRM

## Purpose
Expose TalentBridge customer account, contract, and usage data to the CS team
via Claude Code — enabling natural language queries without requiring backend login.

## Tools
| Tool | Description | Parameters | Returns |
|------|-----------|-----------|---------|
| search_accounts | Find customers by name, domain, or email | query (req), limit (opt, default 5) | Array of {id, name, domain, plan, status} |
| get_contract | Get contract details for an account | account_id (req) | {plan, mrr_twd, expiry_date, days_until_expiry, auto_renew} |
| get_usage_summary | Get usage rollup for last N days | account_id (req), days (opt, default 30, max 90) | {active_users, sessions, top_features} |

## Data Source
- Type: REST API (internal FastAPI service)
- Connection: HTTPS to `api.talentbridge.tw`
- Auth: `TALENTBRIDGE_API_KEY` via env var (sent as `X-API-Key` header)

## .mcp.json
{
  "mcpServers": {
    "talentbridge-crm": {
      "command": "python",
      "args": ["/opt/mcp-servers/talentbridge/server.py"],
      "env": {
        "TALENTBRIDGE_API_URL": "${TALENTBRIDGE_API_URL}",
        "TALENTBRIDGE_API_KEY": "${TALENTBRIDGE_API_KEY}"
      }
    }
  }
}

## Testing Plan
1. search_accounts — test once each with company name, domain, and email; confirm an empty result returns an empty array rather than an error
2. get_contract — query with a valid account_id; with a nonexistent id, confirm the NOT_FOUND format is returned
3. get_usage_summary — days=30 (default); with days=91, confirm it is capped to 90
4. End-to-end: ask "Is TechCorp's contract about to expire?" and confirm Claude automatically chains search → get_contract
```
````
