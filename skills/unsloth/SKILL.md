---
name: unsloth
description: Provides reference guidance for fine-tuning with the Unsloth library, which claims 2-5x faster training and 50-80% less memory, using LoRA and QLoRA on models such as Llama, Mistral, Gemma, and Qwen. Use when the user says 'fine-tune with Unsloth', 'QLoRA on a small GPU', or 'speed up my LoRA training'.
version: 1.0.0
author: Orchestra Research
license: MIT
tags:
- Fine-Tuning
- Unsloth
- Fast Training
- LoRA
- QLoRA
- Memory-Efficient
- Optimization
- Llama
- Mistral
- Gemma
- Qwen
dependencies:
- unsloth
- torch
- transformers
- trl
- datasets
- peft
---

## When to use

- Fine-tuning Llama, Mistral, Gemma, or Qwen with LoRA or QLoRA
- Training runs that run out of GPU memory on a single card
- Debugging Unsloth, trl, or peft code in a fine-tuning script

# Unsloth Skill

Comprehensive assistance with unsloth development, generated from official documentation.

## When to Use This Skill

This skill should be triggered when:
- Working with unsloth
- Asking about unsloth features or APIs
- Implementing unsloth solutions
- Debugging unsloth code
- Learning unsloth best practices

## Quick Reference

### Common Patterns

*Quick reference patterns will be added as you use the skill.*

## Reference Files

This skill includes comprehensive documentation in `references/`:

- **llms-txt.md** - Llms-Txt documentation

Use `view` to read specific reference files when detailed information is needed.

## Working with This Skill

### For Beginners
Start with the getting_started or tutorials reference files for foundational concepts.

### For Specific Features
Use the appropriate category reference file (api, guides, etc.) for detailed information.

### For Code Examples
The quick reference section above contains common patterns extracted from the official docs.

## Resources

### references/
Organized documentation extracted from official sources. These files contain:
- Detailed explanations
- Code examples with language annotations
- Links to original documentation
- Table of contents for quick navigation

### scripts/
Add helper scripts here for common automation tasks.

### assets/
Add templates, boilerplate, or example projects here.

## Notes

- This skill was automatically generated from official documentation
- Reference files preserve the structure and examples from source docs
- Code examples include language detection for better syntax highlighting
- Quick reference patterns are extracted from common usage examples in the docs

## Updating

To refresh this skill with updated documentation:
1. Re-run the scraper with the same configuration
2. The skill will be rebuilt with the latest information

<!-- Trigger re-upload 1763621536 -->

---

**Copyright © 2026 JulieMango.** This remade version (normalised frontmatter, improved description, "When to use" guidance) is © JulieMango. The underlying skill is © its original authors, from [Orchestra-Research/AI-Research-SKILLs](https://github.com/Orchestra-Research/AI-Research-SKILLs) (commit `773a52944ba4`), licensed under **MIT**. The original licence text is in `LICENSES/Orchestra-Research__AI-Research-SKILLs.txt`. Original notices are retained; see `ATTRIBUTIONS.md`.
