# GLM API Configuration Guide

 transcript-fixer calls the AI correction feature through Zhipu GLM's **Anthropic-compatible endpoint**. This section is the single source of truth (SSOT) for API configuration.

## Configuration Priority

1. **Config file** (recommended): `~/.transcript-fixer/config.json`
2. **Environment variables** (explicit override): `GLM_API_KEY`, `ANTHROPIC_API_KEY`, `ANTHROPIC_BASE_URL`, `TRANSCRIPT_FIXER_CONFIG_DIR`
3. **Code defaults**

Environment variables are only for temporary overrides or CI/container scenarios. Do not write keys into your shell profile.

## Recommended Setup

### 1. Initialize the config directory

```bash
uv run scripts/fix_transcription.py --init
```

This automatically creates the `~/.transcript-fixer/` directory and sets its permissions to `0o700`.

### 2. Write the config file

Edit `~/.transcript-fixer/config.json`:

```json
{
  "api": {
    "api_key": "your-glm-api-key",
    "base_url": null,
    "timeout": 60.0,
    "max_retries": 3
  }
}
```

See `references/installation_setup.md` for the full config file template.

### 3. Validate

```bash
uv run scripts/fix_transcription.py --validate
```

## Environment Variable Overrides (Optional)

```bash
# Temporarily override the API key
export GLM_API_KEY="your-glm-api-key"

# Or use the Anthropic-compatible key name
export ANTHROPIC_API_KEY="your-glm-api-key"

# Custom endpoint (advanced)
export ANTHROPIC_BASE_URL="https://open.bigmodel.cn/api/anthropic"

# Custom config directory
export TRANSCRIPT_FIXER_CONFIG_DIR="/path/to/config"
```

## Supported Models

Code defaults:

| Model name | Description | Use |
|---------|------|------|
| GLM-5.2 | Primary model | Used by default, highest accuracy |
| GLM-5-turbo | Fast model | Fallback when the primary model fails, faster |

Model names are passed in through the constructors of `ai_processor.py` / `ai_processor_async.py`. Changing the config file does not change the model automatically; you need to change the code or the call site.

## API Authentication

The GLM Anthropic-compatible endpoint uses the `x-api-key` header, not `Authorization: Bearer`:

```python
headers = {
    "anthropic-version": "2023-06-01",
    "x-api-key": api_key,
    "content-type": "application/json"
}
```

**Key points:**
- Use the `x-api-key` header
- Do not use `Authorization: Bearer`

## API Call Example

```python
import httpx

def call_glm_api(prompt: str, api_key: str) -> str:
    url = "https://open.bigmodel.cn/api/anthropic/v1/messages"
    headers = {
        "anthropic-version": "2023-06-01",
        "x-api-key": api_key,
        "content-type": "application/json"
    }

    data = {
        "model": "GLM-5.2",
        "max_tokens": 8000,
        "temperature": 0.3,
        "messages": [{"role": "user", "content": prompt}]
    }

    with httpx.Client(timeout=60.0, http2=False) as client:
        response = client.post(url, headers=headers, json=data)
        response.raise_for_status()
        return response.json()["content"][0]["text"]
```

Production code should use `build_correction_prompt()` and `parse_anthropic_response()` from `scripts/core/ai_utils.py` rather than hand-written parsing.

## Getting an API Key

1. Visit https://open.bigmodel.cn/
2. Register or log in
3. Go to the API management page
4. Create a new API key
5. Copy the key into the `api.api_key` field of `~/.transcript-fixer/config.json`

## Pricing

See Zhipu AI's official pricing:
- GLM-5.2: billed per token
- GLM-5-turbo: the cheaper option

## Troubleshooting

### 401/403 errors
- Check that the API key is correct
- Confirm you are using the `x-api-key` header, not `Authorization: Bearer`
- Confirm the key has not expired and the balance is sufficient

### Timeout errors
- Increase the `timeout` parameter
- Consider using the faster GLM-5-turbo model

### Config not taking effect
- Confirm the config file path: `~/.transcript-fixer/config.json`
- Confirm the JSON is valid
- Run `--validate` to see which config directory was loaded

## Security Notes

- Do not commit `api_key` to Git
- The script automatically sets config file permissions to `0o600`
- Do not persist `GLM_API_KEY` in your shell profile or `.bashrc`
