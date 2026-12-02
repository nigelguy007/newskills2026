---
name: google-mobile-ads-get-started
description: 'Installs and initializes the Google Mobile Ads SDK for AdMob or Ad Manager in Android, iOS or Unity apps: adds the dependency, sets the application identifier, initializes the SDK and verifies, then asks which ad format to add. Use when: ''install AdMob'', ''set up Google Mobile Ads in my app''.'
metadata:
  version: 1.1.0
  category: GoogleAds
license: Apache-2.0
---

## When to use

- Adding the Google Mobile Ads dependency to a new app
- Setting the application ID and initializing the SDK
- Starting an ad integration before choosing a format

# Google Mobile Ads SDK - Install

## Workflow

1.  **Determine the user's platform**: Identify if the project is Android, iOS,
    or Unity. If unclear, ask before proceeding.

2. **Read the platform guide** for implementation details:
    - Android: `references/android-get-started.md`
    - iOS: `references/ios-get-started.md`
    - Unity: `references/unity-get-started.md`

3. **Follow these steps in order**:
   - [ ] Add the SDK dependency
   - [ ] Set the application identifier
   - [ ] Initialize the SDK
   - [ ] Verify the integration

4. After the SDK is successfully installed, ask the user to select an ad format
   to continue the integration.

---

**Copyright © 2026 JulieMango.** This remade version (normalised frontmatter, improved description, "When to use" guidance) is © JulieMango. The underlying skill is © its original authors, from [google/skills](https://github.com/google/skills) (commit `9bb184823bd1`), licensed under **Apache-2.0**. The original licence text is in `LICENSES/google__skills.txt`. Original notices are retained; see `ATTRIBUTIONS.md`.
