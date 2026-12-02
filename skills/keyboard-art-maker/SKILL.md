---
slug: muapi-keyboard-art-maker
name: keyboard-art-maker
version: 1.0.0
description: Generates a top-down photo of keycaps arranged to spell a custom message, using the muapi image generation CLI with a fixed studio prompt. Use when the user says 'keyboard art', 'keycap text', or 'spell with keys'.
acceptLicenseTerms: true
license: MIT
---

## When to use

- Making a keycap photo that spells a team name or slogan
- Creating a keyboard-themed image for a post or product page
- Generating the image once the user supplies the display text

# Keyboard Art Maker

**Generate artistic top-down photos of keyboard keycaps arranged to spell out custom text messages.**

## Inputs

| Name | Type | Required | Default | Description |
|:---|:---|:---|:---|:---|
| `display_text` | text | yes | — | The text you want to spell out with keycaps (e.g., "WORKFLOWS ON VADOO AI"). |


## Steps

### Phase A — Keyboard Art Generation

Submit the plan with ONE step to generate the artistic keyboard image:

1. **Keyboard Art Generation** — `muapi image generate` (model=`ideogram-v3-t2i`):
   - Prompt: `The photograph captures white keycaps, arranged neatly on a dusty black surface to spell "{{display_text}}". Each keycap displays a crisp black letter, with soft, diffused lighting highlighting the subtle shadows, creating a harmonious contrast between the keycaps and their backdrop, while the top-down shot ensures the phrase is clear and in perfect focus. There should be adequate spacing between words. Cinematic quality, professional studio lighting, 8k resolution.`
   - Aspect ratio: 1:1 or 4:3

After generation, present the final keyboard art image to the user.

## Trigger Keywords

`keyboard art`, `keycap text`, `spell with keys`, `keyboard message`, `custom keycap image`


---

## Notes for the Executing Agent

- This recipe is LLM-orchestrated: read each phase, gather any missing inputs from the user, then call `muapi` CLI commands. Use `muapi auth configure` first if `MUAPI_API_KEY` is unset.
- For model IDs without a CLI alias yet, fall back to the raw endpoint via `curl -X POST https://api.muapi.ai/api/v1/<endpoint> -H "x-api-key: $MUAPI_API_KEY" -H 'content-type: application/json' -d '{...}'` and poll with `muapi predict wait <request_id>`.
- Substitute `{{input_name}}` placeholders with the user's actual inputs before issuing each call.

---

**Copyright © 2026 JulieMango.** This remade version (normalised frontmatter, improved description, "When to use" guidance) is © JulieMango. The underlying skill is © its original authors, from [SamurAIGPT/Generative-Media-Skills](https://github.com/SamurAIGPT/Generative-Media-Skills) (commit `66b55e2a27ee`), licensed under **MIT**. The original licence text is in `LICENSES/SamurAIGPT__Generative-Media-Skills.txt`. Original notices are retained; see `ATTRIBUTIONS.md`.
