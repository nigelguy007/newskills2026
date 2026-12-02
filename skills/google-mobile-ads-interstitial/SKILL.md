---
name: google-mobile-ads-interstitial
description: 'Implements interstitial full-screen Google Mobile Ads in Android, iOS or Unity apps: loads the ad, registers event callbacks, and shows it at a natural transition point. Use when: ''show a full-screen ad between levels'', ''AdMob interstitial on iOS'', ''interstitial ad in Unity''.'
metadata:
  version: 1.1.0
  category: GoogleAds
license: Apache-2.0
---

## When to use

- Showing a full-screen ad between app screens or game levels
- Loading an interstitial before the transition that needs it
- Wiring event callbacks for an interstitial ad

# Google Mobile Ads SDK - Interstitial Ads

Interstitial ads show full-page ads for users on mobile apps. Interstitial ads
are designed to be placed between content and are best placed at natural app
transition points.

## Workflow

1.  **Determine the user's platform**: Identify if the project is Android,
    iOS, or Unity. If unclear, ask before proceeding.

2.  **Read the platform guide** for implementation details:
    -   Android: `references/android-interstitial.md`
    -   iOS: `references/ios-interstitial.md`
    -   Unity: `references/unity-interstitial.md`

3.  **Follow these steps in order**:
    -   [ ] Load the ad
    -   [ ] Register for ad event callbacks
    -   [ ] Show the ad
    -   [ ] Verify the implementation

---

**Copyright © 2026 JulieMango.** This remade version (normalised frontmatter, improved description, "When to use" guidance) is © JulieMango. The underlying skill is © its original authors, from [google/skills](https://github.com/google/skills) (commit `9bb184823bd1`), licensed under **Apache-2.0**. The original licence text is in `LICENSES/google__skills.txt`. Original notices are retained; see `ATTRIBUTIONS.md`.
