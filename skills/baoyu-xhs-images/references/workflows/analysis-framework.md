# Xiaohongshu Content Analysis Framework

Deep analysis framework tailored for Xiaohongshu's unique engagement patterns.

## Purpose

Before creating infographics, thoroughly analyze the source material to:
- Maximize hook power and swipe motivation
- Identify save-worthy and share-worthy elements
- Plan the visual narrative arc
- Match content to optimal style/layout

## Platform Characteristics

Unlike other platforms, Xiaohongshu content must prioritize:
- **Hook Power**: First image decides 90% of engagement
- **Swipe Motivation**: Each image must compel users to continue
- **Save Value**: Content worth bookmarking for later
- **Share Triggers**: Emotional resonance that drives sharing

## Analysis Dimensions

### 1. Content Type Classification

| Type | Characteristics | Best Style | Best Layout |
|------|----------------|------------|-------------|
| Product seeding / recommendation (种草/安利) | Product recommendation, benefits focus | cute/fresh | balanced/list |
| Value-packed tips (干货分享) | Knowledge, tips, how-to | notion | dense/list |
| Personal story (个人故事) | Personal experience, emotional | warm | balanced |
| Review and comparison (测评对比) | Review, comparison, pros/cons | bold/notion | comparison |
| Step-by-step tutorial (教程步骤) | Step-by-step guide | fresh/notion | flow/list |
| Pitfall-avoidance guide (避坑指南) | Warnings, mistakes to avoid | bold | list/comparison |
| Curated list / collection (清单合集) | Collections, recommendations | cute/minimal | list/dense |

### 2. Hook Analysis (Viral Title Potential, 爆款标题潜力)

Evaluate title/hook potential using these patterns:

**Hook Types**:
- **Number hook (数字钩子)**: "5 methods", "Learn it in 3 minutes", "99% of people don't know"
- **Pain-point hook (痛点钩子)**: "Mistakes I've made", "Wish I'd known sooner", "Stop..."
- **Curiosity hook (好奇钩子)**: "Turns out...", "Unbelievably...", "Never expected..."
- **Benefit hook (利益钩子)**: "Save money", "Look better", "Double your efficiency"
- **Identity hook (身份钩子)**: "A must-read for office workers", "For students", "New moms"

**Rating Scale**:
- ⭐⭐⭐⭐⭐ (5/5): Multiple strong hooks combined
- ⭐⭐⭐⭐ (4/5): Clear hook with room for enhancement
- ⭐⭐⭐ (3/5): Basic hook, needs strengthening
- ⭐⭐ (2/5): Weak hook, requires significant improvement
- ⭐ (1/5): No clear hook

### 3. Target Audience (User Personas, 用户画像)

| Audience | Interests | Preferred Style | Content Focus |
|----------|-----------|-----------------|---------------|
| Students (学生党) | Saving money, studying, campus life | cute/fresh | Affordable picks, tutorials, study methods |
| Office workers (打工人) | Efficiency, career, stress relief | minimal/notion | Tools, tips, slacking off at work |
| Moms (宝妈) | Parenting, home, peace of mind | warm/fresh | Practical, safe, experience-based |
| Polished girls (精致女孩) | Beauty, outfits, a sense of ritual | cute/retro | Good-looking, atmosphere, quality |
| Tech geeks (技术宅) | Tools, efficiency, geek culture | notion/chalkboard | In-depth, professional, novel |
| Food lovers (美食爱好者) | Restaurant visits, recipes, reviews | warm/pop | Delicious, easy, visually appealing |
| Travel enthusiasts (旅行达人) | Guides, check-in spots, off-the-beaten-path | fresh/retro | Budget-friendly, pitfall avoidance, photo spots |

### 4. Engagement Potential

**Save Value (收藏价值)**:
- Is it reference material? ✓ High save potential
- Is it a checklist or list? ✓ High save potential
- Is it a tutorial? ✓ High save potential
- Is it time-sensitive news? ✗ Low save potential

**Share Triggers (分享冲动)**:
- "My friend needs to see this too" → High share potential
- "This is exactly me" → Identity resonance
- "So useful, I have to share it" → Utility sharing
- "LOL, show this to my friend" → Entertainment sharing

**Comment Inducement (评论诱导)**:
- Open-ended questions: "Which type are you?"
- Experience sharing: "Tell us your experience in the comments"
- Debate triggers: "What do you think?"
- Help requests: "Any better recommendations?"

**Interaction Design (互动设计)**:
- Polls: "A or B?"
- Challenges: "How many can you do?"
- Tags: "@ the friend who needs this"

### 5. Visual Opportunity Map

| Content Element | Visual Treatment | Example |
|-----------------|------------------|---------|
| Data/statistics | Highlighted numbers, simple charts | "Save 80% of your time" in large type |
| Comparison | Before/after, side-by-side | Left-right split comparison image |
| Steps | Numbered flow, arrows | 1→2→3 flow chart |
| Checklist | Checklist with icons | ✓/✗ list with icons |
| Emotion | Character expressions, scenes | Cartoon character emoji stickers |
| Product | Product showcase, lifestyle | Real product photos + usage scenarios |
| Quote | Quote cards, speech bubbles | Golden-quote card design |

### 6. Swipe Flow Design

Plan the narrative arc across images:

| Position | Purpose | Hook Strategy |
|----------|---------|---------------|
| **Cover (封面)** | Stop scrolling | Strongest visual impact + core title |
| **Setup (铺垫)** | Build context | Pain-point resonance / curiosity |
| **Core (核心)** | Deliver value | Value-packed content, 1-2 key points per page |
| **Payoff (收获)** | Practical takeaway | Actionable advice |
| **Ending (结尾)** | Drive action | CTA + interaction prompt |

**Swipe Motivation Between Images**:
- End each image with a hook for the next
- Use "The next page is even better" type transitions
- Create information gaps that require swiping
- Build anticipation through numbering ("The 3rd one is the most important")

## Output Format

Analysis results should be saved to `analysis.md` with:

```yaml
---
title: "5个让你效率翻倍的AI工具"
topic: 干货分享
content_type: 工具推荐
source_language: zh
user_language: zh
recommended_image_count: 6
---

## Target Audience

- **Primary**: Office workers and freelancers (打工人、自由职业者) - seeking efficiency gains
- **Secondary**: Students (学生党) - needed for writing papers and doing assignments
- **Tertiary**: Content creators (内容创作者) - need AI assistance

## Hook Analysis

**Title hook rating (标题钩子评分)**: ⭐⭐⭐⭐ (4/5)
- ✓ Number hook: "5个" (5)
- ✓ Benefit hook: "效率翻倍" (double efficiency)
- △ Can be strengthened: add an identity tag "打工人必看" (a must-read for office workers)

**Suggested optimization (建议优化)**:
- Original title: "5个让你效率翻倍的AI工具"
- Optimized: "打工人必看！5个让我效率翻倍的AI神器"

## Value Proposition

**Why should users read this? (为什么用户要看？)**
1. **Practical value (实用价值)**: Directly usable tool recommendations
2. **Saves time and effort (省时省力)**: No need to screen tools yourself, just copy the answers
3. **FOMO**: Everyone else is using them, I can't fall behind

**Reason to save (收藏理由)**: A tool list that can be revisited when needed

## Engagement Design

- **Interaction point (互动点)**: End by asking "你最常用哪个？" (Which one do you use most?)
- **Comment inducement (评论诱导)**: "还有什么好用的工具评论区分享" (Share any other useful tools in the comments)
- **Share trigger (分享触发)**: Office workers will forward it to colleagues

## Content Signals

- "AI工具" (AI tools) → notion + dense
- "效率" (efficiency) → notion + list
- "干货" (value-packed tips) → minimal + dense

## Swipe Flow

| Image | Position | Purpose | Hook |
|-------|----------|---------|------|
| 1 | Cover | Attract attention | Title + visual impact |
| 2 | Setup | Build resonance | Why AI tools are needed |
| 3-5 | Core | Core value | 1-2 tools explained in detail per page |
| 6 | Ending | Drive action | Summary + interaction prompt |

## Recommended Approaches

1. **Notion + Dense** - Knowledge-card style, suited to value-packed tips (recommended)
2. **Notion + List** - Clean knowledge-card style
3. **Minimal + Balanced** - Minimalist and upscale, suited to office workers
```

## Analysis Checklist

Before proceeding to outline generation:

- [ ] Can I identify the content type?
- [ ] Is the hook strong enough? (≥3 stars)
- [ ] Do I know the primary audience?
- [ ] Have I identified save/share triggers?
- [ ] Are there clear visual opportunities?
- [ ] Is the swipe flow planned?
- [ ] Have I identified the best style+layout recommendation?
