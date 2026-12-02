---
slug: muapi-one-shot-video
name: one-shot-video
version: 1.0.0
description: Generates one continuous, uncut cinematic video clip through the muapi CLI using Veo 3.1 text-to-video or image-to-video, with a style prompt, duration and aspect ratio, then suggests an alternate angle or added audio. Use when the user says 'make a one-shot video', 'single take video' or 'continuous cinematic shot'.
acceptLicenseTerms: true
license: MIT
---

## When to use

- Creating a single uncut establishing shot from a text scene description
- Animating a reference image into one continuous camera move
- Making a 9:16 single-take clip for a social post

# One-Shot Video

**Generate a single continuous cinematic shot video — no cuts, one seamless flowing scene with dramatic lighting and motion.**

## Inputs

| Name | Type | Required | Default | Description |
|:---|:---|:---|:---|:---|
| `scene` | text | yes | — | The scene to render (e.g. "a chef plating food in a moody Michelin-star kitchen"). |
| `style` | text | no | cinematic, anamorphic lens, shallow depth of field, dramatic lighting | Visual tone and style (e.g. "noir, handheld, golden hour"). |
| `duration` | text | no | 10s | Target duration (e.g. "5s", "10s"). |
| `aspect_ratio` | text | no | 16:9 | Output aspect ratio — "16:9", "9:16", or "1:1". |
| `reference_image` | image_url | no | — | Optional reference image for subject/scene anchoring. |


## Steps

### Phase A — Generate the One-Shot Video

Submit the plan with ONE step:

1. **One-shot video** — If `{{reference_image}}` is provided, use `muapi video generate` (model=`veo3.1-image-to-video`); otherwise use `muapi video generate` (model=`veo3.1-text-to-video`).
   - Prompt: `{{scene}}, one continuous uncut shot, no transitions, camera slowly moves through scene, {{style}}, ultra cinematic, film grain, 4K quality`
   - Aspect ratio: `{{aspect_ratio}}`
   - Duration: `{{duration}}`

After generation, present the video and suggest:
- A second angle variation
- Adding ambient sound with `mmaudio-v2-video-to-video`

## Notes
- Emphasize "no cuts, no transitions" in the prompt for true one-shot feel.
- For portrait/vertical style (9:16), add "vertical format, smartphone framing" to the prompt.
- If the scene involves a person, suggest `kling-v3.0-pro-image-to-video` as an alternative for better human motion.

## Trigger Keywords

`one shot video`, `single take`, `continuous video`, `one take`, `cinematic shot`, `seamless video`


---

## Notes for the Executing Agent

- This recipe is LLM-orchestrated: read each phase, gather any missing inputs from the user, then call `muapi` CLI commands. Use `muapi auth configure` first if `MUAPI_API_KEY` is unset.
- For model IDs without a CLI alias yet, fall back to the raw endpoint via `curl -X POST https://api.muapi.ai/api/v1/<endpoint> -H "x-api-key: $MUAPI_API_KEY" -H 'content-type: application/json' -d '{...}'` and poll with `muapi predict wait <request_id>`.
- Substitute `{{input_name}}` placeholders with the user's actual inputs before issuing each call.

---

**Copyright © 2026 JulieMango.** This remade version (normalised frontmatter, improved description, "When to use" guidance) is © JulieMango. The underlying skill is © its original authors, from [SamurAIGPT/Generative-Media-Skills](https://github.com/SamurAIGPT/Generative-Media-Skills) (commit `66b55e2a27ee`), licensed under **MIT**. The original licence text is in `LICENSES/SamurAIGPT__Generative-Media-Skills.txt`. Original notices are retained; see `ATTRIBUTIONS.md`.
