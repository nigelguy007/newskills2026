---
slug: muapi-rednote-cover
name: rednote-cover
version: 1.0.0
description: Creates a Xiaohongshu (RedNote) cover image in portrait 3:4 or square 1:1, with an optional text overlay, by calling the muapi CLI with a Seedream model, and offers variations and carousel sets. Requires a MUAPI API key. Use when the user says 'make a RedNote cover' or 'xhs cover image'.
acceptLicenseTerms: true
license: MIT
---

## When to use

- Designing a cover for a Xiaohongshu lifestyle or fashion post
- Editing a product or subject photo into a RedNote-style cover
- Generating a three-image carousel for a RedNote post

# RedNote Cover

**Create a Xiaohongshu (RedNote/小红书) style cover image — vibrant, lifestyle-focused, with aesthetic typography overlay suitable for the Chinese social platform.**

## Inputs

| Name | Type | Required | Default | Description |
|:---|:---|:---|:---|:---|
| `topic` | text | yes | — | The post topic (e.g. "morning skincare routine", "cozy café study vlog", "ootd autumn fashion"). |
| `style` | text | no | aesthetic, warm tones, lifestyle photography | Visual style (e.g. "minimalist Korean aesthetic", "cottagecore", "dark moody luxe", "bright Taiwanese street style"). |
| `text_overlay` | text | no | — | Optional Chinese or English text to appear in the cover design (e.g. "今日穿搭✨" or "Morning Glow"). |
| `orientation` | text | no | portrait | Image orientation — "portrait" (3:4) for feed, "square" (1:1) for grid. |
| `reference_image` | image_url | no | — | Optional reference photo of the subject or product. |


## Steps

### Phase A — Cover Image

Submit the plan with ONE or TWO steps:

1. **Cover image** — If `{{reference_image}}` is provided, use `muapi image edit` (model=`bytedance-seedream-v4.5-edit`); otherwise use `muapi image generate` (model=`bytedance-seedream-v4.5`).
   - Prompt: `Xiaohongshu (RedNote/小红书) style cover photo for {{topic}} post. {{style}}. Aesthetic lifestyle photography, soft natural lighting, visually appealing composition, clean and airy feel. High engagement social media cover, editorial quality. Platform optimized for Chinese lifestyle app.`
   - If `{{text_overlay}}` is provided, append: `Include elegant text overlay saying "{{text_overlay}}" in a stylish font, placed at top or bottom third of image.`
   - Aspect ratio: `3:4` if orientation is portrait, `1:1` if square

After generation, present the cover and offer:
- A set of 3 variations with different color moods (warm / cool / neutral)
- A carousel set (3 images for a RedNote carousel post)
- Upscaling for print/export quality

## Notes
- RedNote covers perform best with: soft bokeh backgrounds, centered subjects, warm or pastel tones, and clear visual hierarchy.
- If topic is fashion/outfit, suggest `ugc-lifestyle-try-on` skill for wearable product shots.
- Korean/Japanese aesthetic filters (soft, matte, film grain) trend highly on the platform.

## Trigger Keywords

`rednote`, `xiaohongshu`, `小红书`, `red note`, `rednote cover`, `xhs cover`, `chinese social`, `lifestyle cover`


---

## Notes for the Executing Agent

- This recipe is LLM-orchestrated: read each phase, gather any missing inputs from the user, then call `muapi` CLI commands. Use `muapi auth configure` first if `MUAPI_API_KEY` is unset.
- For model IDs without a CLI alias yet, fall back to the raw endpoint via `curl -X POST https://api.muapi.ai/api/v1/<endpoint> -H "x-api-key: $MUAPI_API_KEY" -H 'content-type: application/json' -d '{...}'` and poll with `muapi predict wait <request_id>`.
- Substitute `{{input_name}}` placeholders with the user's actual inputs before issuing each call.

---

**Copyright © 2026 JulieMango.** This remade version (normalised frontmatter, improved description, "When to use" guidance) is © JulieMango. The underlying skill is © its original authors, from [SamurAIGPT/Generative-Media-Skills](https://github.com/SamurAIGPT/Generative-Media-Skills) (commit `66b55e2a27ee`), licensed under **MIT**. The original licence text is in `LICENSES/SamurAIGPT__Generative-Media-Skills.txt`. Original notices are retained; see `ATTRIBUTIONS.md`.
