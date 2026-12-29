# Stepstones — Style Reference

> temple manuscript at dusk

**Theme:** light (parchment), with a dark immersive mode during practice.

Values are taken from `packages/core/lib/src/presentation/design_spec.dart` and the shared widgets in `packages/core/lib/src/presentation/view/`. Items marked **Target** are agreed tidy-ups not yet in code; the rest describes the code as it is.

Stepstones reads like a page from a temple manuscript: a warm, procedurally textured parchment canvas, ink-black type with slab serif titles over a plain sans serif, and a single crimson seal reserved for the act of beginning a session. Surfaces are paper tones stacked by lightness rather than by shadow; cards are lighter vellum lifted by a faint 1px highlight, wells are darker ochre pressed in by an inset shadow. Shapes are soft: 8px cards, stadium pills for every button. Motion is slow and staggered, elements fade in one after another like ink settling into paper. Gold appears only where something is lit: the word being chanted, the selected option.

## Tokens — Colors

### Paper (surfaces)

| Name | Value | Token | Role |
|---|---|---|---|
| Parchment | `#E0CD95` | `--color-parchment` | App canvas. Rendered via the parchment shader; flat fill when shaders are off. Also the Material `surface`. |
| Vellum | `#F4EDD8` | `--color-vellum` | Raised surfaces: cards, text inputs, app bar text on ink, text on ink buttons. Most-used color in the app. |
| Ochre Well | `#D7BE75` | `--color-ochre-well` | Sunken surfaces (`InsetSurface`): wells, pickers, recessed groups. |

### Ink (text and primary actions)

| Name | Value | Token | Role |
|---|---|---|---|
| Ink | `#000000` | `--color-ink` | Body and display text, app bar foreground, default button fill, separator gems. |
| Charcoal | `#4A4A4A` | `--color-charcoal` | Secondary text, hints, input icons, outlines on toggles (1.5px). |
| Chalk | `#EEEEEE` | `--color-chalk` | Text and icons on dark practice screens (chanting player, lyrics) and on imagery. |

### Seal (accent)

| Name | Value | Token | Role |
|---|---|---|---|
| Seal Crimson | `#BB0A11` | `--color-seal` | Start-session button gradient stop A. The one call to begin. |
| Ember | `#E4002B` | `--color-ember` | Start-session gradient stop B; animated by the `gradient_flow` shader. |
| Crimson | `#B22222` | `--color-crimson` | Theme seed color, stadium base under the shader, the support screen's tip button. **Target:** fold into Seal Crimson. |
| Gilt | `#EFBF04` | `--color-gilt` | "Lit" state only: the chanted word, a selected interval/warm-up value, an add affordance. |

### Status

| Name | Value | Token | Role |
|---|---|---|---|
| Error | `#BA1B1A` | `--color-error` | Validation and error states; input error border at 50% alpha. Always paired with text, since it sits close to Seal Crimson. |

**Contrast:** Ink on Parchment 13.3:1, Charcoal on Parchment 5.6:1, Vellum on Seal Crimson 5.7:1, Vellum on Ember 4.1:1 (large bold only). Gilt on Ink 12.1:1; Gilt on paper fails (1.5:1 on Vellum, 1.1:1 on Parchment), so Gilt is only ever set on Ink or dark grounds, or used as a fill under Ink text. Error on bare Parchment is 4.1:1, so error text sits on Vellum.

**Target — remove unused palette entries:** `ecru` (same value as Parchment), `navyBlue`, `burgundy`, `parchment #F1E9D2`, `midnightBlue`, `armyGreen`, `lavender`, `mintGreen`, `blushPink`. None are referenced outside `design_spec.dart`.

## Tokens — Typography

### Bitter — titles
- **Token:** `--font-title`, `DesignSpec.titleFontFamilyName`
- **Weights:** 100–900 (variable font); used 400, 700 (titles), 800 (chant titles), 900 (login headline)
- **Fallback:** Georgia, serif
- **Role:** Display, headline and `title-lg` roles, and chant lyrics. The slab serif keeps the manuscript voice. It has the Hungarian letters and all Sanskrit accents except ṝ.

### Open Sans — body
- **Token:** `--font-body`, `DesignSpec.bodyFontFamilyName`
- **Weights:** 300–800 (variable font); used 300 (running timer), 400 (body), 500 (labels), 700 (numerals), 800 (buttons)
- **Fallback:** system sans-serif
- **Role:** All other text, all button labels, the running timer and the player times. All digits have the same width, so changing numbers stay still. It has the Hungarian letters but not the Sanskrit letters with a dot below (ṃ, ṣ, ṇ).

### Type Scale

Material 3 default sizes (decided 2026-11-28) on Bitter and Open Sans (decided 2026-12-29). Use `Theme.of(context).textTheme` roles; override weight or color with `copyWith`, never the size.

| Role | Family | Weight | Size | Line Height | Letter Spacing | Token |
|---|---|---|---|---|---|---|
| display-lg | Bitter | 400 | 57 | 64 | -0.25 | `--text-display-lg` |
| headline-lg | Bitter | 400 | 32 | 40 | 0 | `--text-headline-lg` |
| headline-md | Bitter | 400 | 28 | 36 | 0 | `--text-headline-md` |
| headline-sm | Bitter | 400 | 24 | 32 | 0 | `--text-headline-sm` |
| title-lg | Bitter | 400 | 22 | 28 | 0 | `--text-title-lg` |
| title-md | Open Sans | 500 | 16 | 24 | 0.15 | `--text-title-md` |
| title-sm | Open Sans | 500 | 14 | 20 | 0.1 | `--text-title-sm` |
| body-lg | Open Sans | 400 | 16 | 24 | 0.5 | `--text-body-lg` |
| body-md | Open Sans | 400 | 14 | 20 | 0.25 | `--text-body-md` |
| body-sm | Open Sans | 400 | 12 | 16 | 0.4 | `--text-body-sm` |
| label-md | Open Sans | 500 | 12 | 16 | 0.5 | `--text-label-md` |
| timer | Open Sans | 300 | 96 | 1.0 | 0 | `--text-timer` |
| numeral | Open Sans | 700 | 16 | 20 | 0 | `--text-numeral` |

Button labels reuse `label-md` / `title-md` / `title-lg` in Open Sans at its heaviest weight (800); the code asks for 900.

## Tokens — Spacing & Shapes

**Base unit:** 4px. **Density:** comfortable; one screen padding of 16px, content capped at 480px wide.

### Spacing scale

One scale for both gaps and padding; the constant's name is its value (decided 2026-11-28). `Gap.xxs()` … `Gap.xxl()` map to 2 … 48.

| Dart | Value | Token | Typical use | Was |
|---|---|---|---|---|
| `DesignSpec.space2` | 2 | `--space-2` | Hairline gaps | `spacingXxs`, `paddingXxs` |
| `DesignSpec.space4` | 4 | `--space-4` | Icon-to-label | `spacingXs`, `paddingXs` |
| `DesignSpec.space8` | 8 | `--space-8` | Input padding, small button vertical | `spacingSm`, `paddingSm` |
| `DesignSpec.space12` | 12 | `--space-12` | Medium button vertical, gem gaps | `paddingMd` |
| `DesignSpec.space16` | 16 | `--space-16` | Screen gutter (`screenPadding`), card padding | `spacingMd`, `paddingLg` |
| `DesignSpec.space20` | 20 | `--space-20` | Medium button horizontal | `paddingXl` (21) |
| `DesignSpec.space24` | 24 | `--space-24` | Section gaps, gem row padding | `spacingLg` |
| `DesignSpec.space32` | 32 | `--space-32` | Large button horizontal | `spacingXl`, `padding2Xl` |
| `DesignSpec.space48` | 48 | `--space-48` | Major separation | `spacing2xl`, `padding3Xl` |
| `DesignSpec.space64` | 64 | `--space-64` | Screen-level breathing room | `spacing3xl`, `padding4Xl` |
| `DesignSpec.space96` | 96 | `--space-96` | Hero spacing | `spacing4xl` (90, unused) |

### Radius

| Element | Value | Token |
|---|---|---|
| Small chips, badges | 4 | `--radius-sm` |
| Cards, inset wells, inputs | 8 | `--radius-md` |
| Sheets, large panels | 16 | `--radius-lg` |
| Buttons, start button, toggles | stadium (9999) | `--radius-pill` |

### Shadows

| Name | Value | Token |
|---|---|---|
| Card | `1px 2px 1px rgba(0,0,0,0.26)` | `--shadow-card` |
| Inset well | inset `3px 6px 20px rgba(0,0,0,0.20)` | `--shadow-inset` |

### Fixed sizes

| Name | Value |
|---|---|
| Input height | 48 |
| Large button height | 60 |
| Bottom action clearance | 92 (large button + 32) |
| Circles | 48 / 64 / 96 / 128 |
| Bottom sheet drag handle | 48 × 4 |
| Breakpoints | 360 / 480 / 768 / 1024 / 1280 |

## Components

### Start Session Button
**Role:** The single seal on the page; begins a practice.
Stadium shape, `--color-crimson` base with an animated `gradient_flow` shader between Seal Crimson and Ember. Label in Vellum. Falls back to a flat Seal Crimson stadium when shaders are disabled. One per screen.

### App Button (ink)
**Role:** Primary and secondary actions.
Stadium, fill Ink, label weight 900. Sizes: small `label-md`, 8×16 padding; medium `title-md`, 12×20; large `title-lg`, 16×32 (60 tall). Disabled: label darkened 20% toward Ink, no fill change. No elevation in any state. **Target:** default label color Vellum instead of pure white.

### Card
**Role:** Groups related content on the parchment.
Fill Vellum, radius 8, `--shadow-card`, 1px border of Vellum lerped 33% toward white as a top highlight. Optional title in `title-sm` bold, one line, ellipsis; 16px padding on all sides.

### Inset Surface
**Role:** A well pressed into the page, for pickers and recessed groups.
Fill Ochre Well, radius 8, inner shadow `3px 6px 20px` at 20% black.

### Text Input
**Role:** Single-line entry.
48 tall, filled Vellum, 2px Vellum border (no focus color change), radius 8, 8px content padding, label never floats. Icons and hints in Charcoal. Error border Error at 50% alpha.

### Selection Card
**Role:** One choice in a set (warm-up length, interval count).
Unselected: Vellum fill, Ink text. Selected: Ink fill, Gilt text (12.1:1). Radius 16, `shadow-card`, 12×16 padding; the fill and text color cross-fade over ~300ms. Seen in `warmup_input_view.dart` and `interval_input.dart`.

### Add Chant Button
**Role:** Adds a chant to the playlist from the add-chant sheet.
Small pill, `labelSmall` bold caps with an icon. Add: Gilt fill, Ink label and add icon. Added (1.5s after tap): Ink fill, Vellum label and check icon (17.9:1). Confirmation is carried by the icon and word, not by a status color.

### Separator Gem
**Role:** Ornamental divider between sections.
A row of N diamonds, 12px, Ink, spaced 12px, 24px vertical padding.

### App Bar
**Role:** Title and back navigation.
Transparent onto Parchment, Ink foreground, no elevation.

### Practice Player (dark)
**Role:** Immersive chanting and timer views.
Chalk text and icons over dark imagery; disabled controls at white 54%. The active lyric word is Chalk, the word being sung is Gilt.

## Do's and Don'ts

### Do
- Use Seal Crimson for one action per screen: starting a session (the support screen's tip button is the only other exception).
- Put content on Vellum cards over the Parchment canvas; use Ochre Well to recess, never to raise.
- Use Open Sans for every number that changes while the user looks at it, such as the running timer and the player times.
- Reveal lists with the stagger helpers (`reveal(order)`, `revealListAnimation`): 640ms ease-out fade, 64ms apart.
- Keep content within 480px and pad screens by 16px.
- Use tokens from `DesignSpec` and `AppColors`; add a token before adding a value.
- Provide a flat-color fallback for every shader surface.

### Don't
- Don't use Gilt as decoration; it means "this is lit or selected right now".
- Don't set Gilt text on paper; use a Gilt fill behind Ink text, or Gilt on Ink/dark only.
- Don't use pure white surfaces; the lightest paper is Vellum.
- Don't add elevation shadows to buttons; they sit flat on the page.
- Don't introduce a new red; Error and Seal Crimson already sit close, so errors always carry text.
- Don't use raw numbers for spacing; use a `DesignSpec.space*` constant.
- Don't animate faster than ~250ms for reveals; the app should feel unhurried.

## Surfaces

| Level | Name | Value | Purpose |
|---|---|---|---|
| -1 | Ochre Well | `#D7BE75` + inset shadow | Recessed groups, pickers |
| 0 | Parchment | `#E0CD95` (shader texture) | Canvas |
| 1 | Vellum | `#F4EDD8` + card shadow | Cards, inputs, sheets |
| dark | Practice | imagery / near-black | Immersive practice screens |

## Elevation

Depth comes from paper tone first: lighter is closer, darker is deeper. A 1px light top border and a tight 1px-blur shadow lift cards just off the page; wells use a soft inner shadow. Material elevation is turned off on the app bar and buttons.

## Motion

| Pattern | Duration | Curve | Notes |
|---|---|---|---|
| List reveal | 640ms, 64ms stagger | easeOut | `reveal`, `revealListAnimation` |
| Grid reveal | 1024ms, 64ms per (x+y) | easeOutQuad | Diagonal wave |
| Loading reveal | 512ms after 256ms | linear | Avoids flash on fast loads |
| Wipe reveal | `Durations.extralong4` | linear | `revealWipe` mask |
| Spring | stiffness 120, damping 30 | `SpringCurve` | Settling motion |

Haptics: a light tap (`context.hapticsTap()`) accompanies primary taps.

## Imagery

Procedural textures over photographs: the parchment shader on the canvas, the gradient-flow shader in the start button, a particle field for ambience. Ornament is geometric (gem diamonds), never illustrated clip art. Profile photos are circular at the circle sizes.

## Layout

Single column, centered, max 480px. Primary action pinned at the bottom with 92px clearance for scrolling content. Sections separated by space or a gem row, not rules.

## Agent Prompt Guide

**Quick color reference**
- Text: Ink `#000000`, secondary Charcoal `#4A4A4A`, on dark Chalk `#EEEEEE`
- Background: Parchment `#E0CD95`
- Raised surface: Vellum `#F4EDD8`; recessed: Ochre Well `#D7BE75`
- Primary action: Ink pill, Vellum label
- The one accent: Seal Crimson `#BB0A11` → Ember `#E4002B` (start session only)
- Lit/selected: Gilt `#EFBF04`

**Example component prompts**
- "Build a settings card: `AppCard` with a `title-sm` bold title, rows of `body-md` Ink text with Charcoal helper text, 16px padding, separated by `Gap.medium()`."
- "Add a duration picker as a row of selection cards; numbers in Bitter, the selected card Ink with Gilt text, the rest Vellum with Ink text."
- "Bottom of the timer setup screen: one `SessionStartButton`, full width within 480px, with `DesignSpec.bottomActionSpacingSliver` above the scroll end."
- "Stats list: each item an `AppCard`, revealed with `.reveal(index)`; empty state centered `body-lg` Charcoal text with a 3-gem `SeparatorGem` above."

## Quick Start

```css
:root {
  --color-parchment: #E0CD95;
  --color-vellum: #F4EDD8;
  --color-ochre-well: #D7BE75;
  --color-ink: #000000;
  --color-charcoal: #4A4A4A;
  --color-chalk: #EEEEEE;
  --color-seal: #BB0A11;
  --color-ember: #E4002B;
  --color-crimson: #B22222;
  --color-gilt: #EFBF04;
  --color-error: #BA1B1A;

  --font-title: "Bitter", Georgia, serif;
  --font-body: "Open Sans", system-ui, sans-serif;

  --radius-sm: 4px;
  --radius-md: 8px;
  --radius-lg: 16px;
  --radius-pill: 9999px;

  --shadow-card: 1px 2px 1px rgba(0, 0, 0, 0.26);
  --shadow-inset: inset 3px 6px 20px rgba(0, 0, 0, 0.20);

  --max-content: 480px;
  --screen-padding: 16px;
}
```

In Flutter the source of truth is `DesignSpec` / `AppColors` in `packages/core`.
