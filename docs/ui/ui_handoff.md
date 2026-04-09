# UI Handoff for Antigravity

## Goal

Use the provided branding files and UI reference images to restyle the existing Flutter app for **塊陶啊!!**.

This task is a **visual / UX adaptation task**, not a full app rewrite.

The Flutter project already exists.  
You should preserve the current architecture whenever possible and focus on rebuilding the UI to match the brand direction.

---

## Read these files first

Visual sources of truth:

- `assets/branding/runnao_logo.png`
- `assets/branding/home-reference-01.png`
- `assets/branding/home-reference-02.png`
- `assets/branding/social-reference-01.png`

Documentation sources of truth:

- `docs/ui/kuaitao_brand_ui_spec.md`

---

## Product rules that must remain true

1. **On-time leave gets the highest score**
2. Early leave can score, but must not outrank on-time leave
3. Late leave scores lower, but still deserves emotional acknowledgment
4. Time must use the user’s **local device time**
5. In the **final 1 minute** before leave time, the UI should switch to a **millisecond countdown mode**
6. The app should feel like an emotional “off-duty ritual,” not a cold attendance tracker

---

## Design direction to follow

Follow the logo and screenshots closely.

The UI must feel:

- energetic
- orange-dominant
- comic-like
- expressive
- fast
- emotional
- brand-led

Do **not** redesign into:

- generic SaaS UI
- generic finance UI
- generic productivity dashboard
- plain Material app with default widgets only

This product should look like a branded consumer app with a mascot-like attitude.

---

## Core screens to update

### 1. Home
Priority: Highest

Must include:

- strong branded hero section
- current time
- leave time
- countdown / overtime state
- clear primary CTA button
- score emphasis
- golden timing progress
- emotional status messaging

### 2. History
Must feel like a performance / battle log, not a spreadsheet.

### 3. Social
Must include UI for:

- friends
- add friend
- post composer
- post feed
- like
- comment
- share

### 4. Leaderboard
Must rank by score first, time second.

### 5. Achievements
Should feel like a game progression screen.

### 6. Profile
Should reflect the same branded design system.

---

## Execution constraints

- Keep existing Flutter architecture if possible
- Do not rewrite app logic unless required for UI state
- Prefer reusable Flutter components
- Create or update design tokens where useful
- Reuse a consistent visual system across all screens
- Use Flutter-native implementation instead of trying to literally convert React code line-by-line

---

## Expected implementation approach

Please do the work in this order:

1. Read the repository and understand current Flutter structure
2. Read the branding images and UI spec
3. Audit current screens and identify mismatches
4. Rebuild Home screen first
5. Rebuild Social screen second
6. Align History / Leaderboard / Achievements / Profile
7. Extract reusable theme tokens and shared widgets
8. Summarize changes and remaining gaps

---

## Important visual notes

### Home screen
The Home screen is the brand moment.

It should not feel like a simple dashboard.  
It should feel like an “I’m escaping work now” ritual.

### Typography
Use strong hierarchy.  
Titles should feel bold and expressive.

### Surfaces
Use rounded corners, warm shadows, orange-tinted accents, and strong card identity.

### Mascot direction
You do not need to create production illustration assets unless needed, but the UI should preserve the mascot-like playful tone shown in the references.

---

## Specific wording guidance

Use wording closer to:

- 現在時間
- 下班時間
- 準時下班
- 滿分衝線
- 最後衝刺
- 已超時
- 今日戰報
- 下班戰績
- 好友社交牆

Avoid stiff enterprise wording.

---

## Acceptance criteria

This task is successful when:

- the Flutter UI clearly matches the provided references
- the brand feels coherent with the logo
- the Home screen feels high-impact
- the scoring hierarchy is correctly represented
- local time and final-minute precision mode are reflected in UI
- social features are visible in the Social tab UI
- all updated screens feel like one unified product

---

## Final output required

After completing the work, provide:

1. a summary of changed files
2. a summary of reusable UI/theme pieces added
3. any remaining mismatches between Flutter UI and the reference screenshots
4. any blockers that require manual designer input