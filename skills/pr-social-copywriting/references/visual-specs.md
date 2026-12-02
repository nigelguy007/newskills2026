# Visual Specs — Platform Visual Specifications

Each platform's algorithm has clear preferences for visual formats. The wrong size or format directly leads to cropping, reduced reach, or the content being flagged as low quality.

---

## Instagram

### Image Formats and Sizes

| Format | Size (px) | Aspect Ratio | Notes |
|------|-----------|--------|------|
| Square Feed | 1080 × 1080 | 1:1 | Safest option; thumbnail displays in full |
| Portrait Feed | 1080 × 1350 | 4:5 | **Takes up the most space in the feed, higher reach** |
| Landscape Feed | 1080 × 566 | 1.91:1 | Good for scenery and banners; smaller thumbnail |
| Stories / Reels cover | 1080 × 1920 | 9:16 | Bottom 250px is covered by the UI |
| Reels video | 1080 × 1920 | 9:16 | Up to 90 seconds; 15-30 seconds recommended |
| Single Carousel slide | 1080 × 1080 or 1080 × 1350 | Same as Feed | Keep the same ratio within one carousel |

### Safe Zone

The top and bottom of Stories and Reels are each covered by UI elements:

```
┌─────────────────────┐ ← Top ~250px: account name, progress bar
│   ⚠ Avoid placing text │
├─────────────────────┤
│                     │
│   ✅ Safe creative area │ ← Middle ~1420px
│   (text / key visual)   │
│                     │
├─────────────────────┤
│   ⚠ Avoid placing text │ ← Bottom ~250px: like, comment, share buttons
└─────────────────────┘
```

### Video Specs

| Item | Feed Video | Reels | Stories |
|------|-----------|-------|---------|
| Format | MP4 / MOV | MP4 / MOV | MP4 / MOV |
| Max file size | 100 MB | 1 GB | 4 GB |
| Frame rate | 23-60 fps | 23-60 fps | 23-60 fps |
| Recommended bitrate | 3,500 kbps | 5,000+ kbps | 3,500 kbps |
| Captions | Strongly recommended (85% of views are muted) | Strongly recommended | Optional |

### Carousel Design Principles

- **The first slide decides the click-through rate**: use visual suspense (such as "→ Swipe to see the full list")
- **Consistent style**: use the same color scheme, fonts, and layout logic throughout the carousel
- **Maximum 10 slides**: completion rates drop sharply beyond 7 slides
- **Put the CTA on the last slide**: "Save for later 📌" or "Follow for more"

---

## Facebook

### Image Formats and Sizes

| Format | Size (px) | Notes |
|------|-----------|------|
| Feed post | 1200 × 630 | 1.91:1, most versatile |
| Square post | 1080 × 1080 | 1:1 |
| Event cover | 1920 × 1005 | About 16:9 |
| Group cover | 1640 × 856 | |
| Page cover | 851 × 315 (desktop) / 640 × 360 (mobile) | Both edges may be cropped |

### Text Overlay Limits

Facebook's ad system has historically limited the share of an image covered by text (the old rule was 20%, now relaxed). For organic posts, we still recommend:

- **Organic posts**: keep text under 30% of the image, leaving visual breathing room
- **Ad campaigns**: Meta recommends using as little text as possible and letting the image carry the story

### Video Specs

| Item | Spec |
|------|------|
| Recommended size | 1280 × 720 (minimum) |
| Aspect ratio | 16:9 (landscape), 4:5 (portrait, works well on mobile) |
| Max length | 240 minutes |
| Max file size | 10 GB |
| Recommended length | 1-3 minutes (for organic reach) |
| Captions | Required (80% of views are muted) |

---

## LinkedIn

### Image Formats and Sizes

| Format | Size (px) | Notes |
|------|-----------|------|
| Feed post (landscape) | 1200 × 627 | Most versatile |
| Feed post (square) | 1080 × 1080 | Works well on mobile |
| Article cover | 1920 × 1080 | For the Article feature |
| Personal cover | 1584 × 396 | |
| Company cover | 1128 × 191 | |

### Documents / Carousel (Document Post)

LinkedIn's "document upload" feature can serve as a Carousel alternative:

- **Format**: PDF (recommended), PPT
- **Page count**: 5-15 pages recommended
- **Size per page**: 1080 × 1080 (square) or 1080 × 1350 (4:5)
- **Effect**: LinkedIn's algorithm gives document posts significantly better organic reach than image posts
- **Design tip**: the title on the first page must be strong; put the CTA and a follow prompt on the last page

### Video Specs

| Item | Spec |
|------|------|
| Aspect ratio | 16:9, 1:1, 4:5, 9:16 all work |
| Recommended size | 1920 × 1080 |
| Max length | 10 minutes |
| Max file size | 5 GB |
| Recommended length | **30-90 seconds** (B2B audiences have limited patience) |
| Captions | Required |

### LinkedIn Visual Design Guidelines

- Avoid heavily stylized visuals (those with a strong entertainment feel) — designs that are **clean and information-dense** fit the platform's atmosphere better
- Infographics perform especially well on LinkedIn
- Profile photo clarity directly affects trust: 400 × 400 or larger is recommended

---

## X / Twitter

### Image Formats and Sizes

| Format | Size (px) | Aspect Ratio | Notes |
|------|-----------|--------|------|
| Single image | 1600 × 900 | 16:9 | Cropped to 2:1 in the timeline |
| Timeline-safe display | 1200 × 675 | 16:9 | Displays in full without cropping |
| Square | 1080 × 1080 | 1:1 | Usable but doesn't take up the most space |
| 4 images side by side | 1200 × 675 each | 16:9 | More than 4 not supported |

> **Note**: The X timeline crops images to a roughly 2:1 preview, so key visual elements should sit near the center and toward the top to avoid being cut off.

### Video Specs

| Item | Spec |
|------|------|
| Max length | 2 min 20 sec (free) / longer (X Premium) |
| Max file size | 512 MB |
| Recommended length | **15-45 seconds** (X audiences have short attention spans) |
| Format | MP4 / MOV |
| Aspect ratio | 16:9 or 1:1 |

### Recommendations for Using Visuals on X

- X is a text-first platform; visuals support the copy rather than dominate it
- Charts, screenshots, and conversation screenshots get high repost rates
- Don't add an image to every post — **text-only hot takes** often get higher engagement than image-and-text posts

---

## Threads

### Image and Video Specs

| Format | Size (px) | Notes |
|------|-----------|------|
| Image | 1080 × 1080 (1:1) or 1080 × 1350 (4:5) | Shares its underlying infrastructure with Instagram |
| Video | 1080 × 1920 (9:16) | Up to 5 minutes |

Threads is currently text-focused, and visuals are used less than on Instagram; over-designed visuals tend to feel unnatural.

---

## Cross-Platform Visual Production Decision Framework

### Workflow for Adapting One Set of Assets

When the same topic needs to be published on multiple platforms, we don't recommend remaking the assets. Instead, adapt from a **master asset size**:

```
Master asset: 1080 × 1350 (4:5) — suits IG Feed + Facebook
    ↓ Crop the central 1080 × 1080  → Facebook square / IG Carousel
    ↓ Crop to 1200 × 627            → LinkedIn landscape
    ↓ Crop to 1600 × 900            → X/Twitter
    ↓ Extend the background to 9:16 → Stories / Reels cover
```

**Recommended Canva / Figma workflow**:
1. Create the master canvas at 1080 × 1350
2. Keep the key visual elements within the central 1080 × 1080 safe area
3. Fill the extended top and bottom areas with the background color or a blurred extension
4. When exporting, use the "Resize" feature and check the crop of each version one by one

### Visual Selection Matrix

| Post Goal | Instagram | LinkedIn | Facebook | X |
|---------|-----------|----------|---------|---|
| Brand awareness | High-quality photo / Reels | Infographic | Photo + short text | Text only or screenshot |
| Education / tutorial | Carousel (step-by-step graphics) | Document upload (PDF) | Video | Screenshot + text explanation |
| Event promotion | Stories + Countdown | Event post | Events feature | Image + date |
| Product showcase | Reels / photo | Image + data | Photo album | Image |
| Community engagement | Q&A Stories | Text-only post | Poll | Text-only poll |

---

## Font and Text Overlay Considerations

### Minimum Readable Font Size (by output format)

| Platform Output Scenario | Recommended Minimum Font Size |
|------------|------------|
| IG Feed (mobile reading) | 24pt (on a 1080px canvas) |
| IG Stories text | 32pt |
| LinkedIn infographic | 20pt |
| Thumbnail / cover title | 48pt or above |

### Contrast Rules

Text overlaid on images must meet the WCAG AA standard:
- Regular text: contrast ratio ≥ 4.5:1
- Large text (18pt+ bold): contrast ratio ≥ 3:1
- Tools: Stark (Figma plugin) or WebAIM Contrast Checker

**Common mistake**: white text on a light image background is completely unreadable on a phone screen under outdoor brightness. Fix: add a semi-transparent dark overlay beneath the text (opacity 50-70%).

---

## Brand Consistency Checklist

Confirm before every post:

- [ ] The primary colors match the brand palette (no more than 3 colors)
- [ ] The fonts match the brand fonts
- [ ] The logo position is fixed (bottom right or top left recommended)
- [ ] The image style (photography / illustration / flat) is consistent from post to post
- [ ] Sizes have been confirmed separately for each platform, with no important elements cropped out
