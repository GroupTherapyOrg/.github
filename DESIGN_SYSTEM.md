# GroupTherapyOrg Design System

A shared visual language for the GroupTherapyOrg ecosystem: **WasmTarget.jl**, **Therapy.jl**, **WasmMakie.jl**, **Snapshot.jl**, and **SpaceStation.jl**.

Grounded in Japanese gallery minimalism: deep matte obsidian (`#0D0D0D`) or warm alabaster washi (`#F6F5F1`), vast quiet negative space (*ma*), whisper-thin gossamer hairline geometry in four ultra-muted ink tones, and wide-tracked light-weight uppercase typography.

---

## 1. Principles

1. **Vast quiet *ma* (negative space).** Leave generous, deliberate emptiness around every mark, heading, and section. Asymmetric balance (*fukinsei*) replaces crowded grids.
2. **Gossamer hairlines over chunky fills.** Marks use fine, breathy `1.2pt` to `1.8pt` strokes (`0.55` to `0.78` opacity) rather than heavy icons or solid badges.
3. **Ultra-muted gallery ink.** Four desaturated pigments carry quiet distinction without ever shouting over prose or code.
4. **Refined, understated typography.** Light-weight wide-tracked uppercase labels for exhibition titles; calm humanist sans and `JuliaMono` for documentation and code.
5. **Reproducible assets.** Every GroupTherapyOrg emblem and banner is generated programmatically in pure Julia with `CairoMakie` via [`logos/generate_logos.jl`](logos/generate_logos.jl). `SpaceStation.jl` retains its own original planetary emblem at [`SpaceStation.jl/frontend/img/spacestation.svg`](https://github.com/GroupTherapyOrg/SpaceStation.jl/blob/main/frontend/img/spacestation.svg).

---

## 2. Color Tokens

### Light Theme ("Alabaster Washi")

Warm handmade alabaster paper with sumi ink typography and delicate hairlines.

| Token | Value | Role |
|---|---|---|
| `--gt-bg` | `#F6F5F1` | Page and gallery card background |
| `--gt-surface` | `#FFFFFF` | Elevated cards, panels, code containers |
| `--gt-surface-subtle` | `#ECEAE3` | Recessed fills, table headers, subtle hover |
| `--gt-ink` | `#1A1A18` | Primary headings and body text (Sumi ink) |
| `--gt-ink-secondary` | `#5C5A52` | Secondary copy, captions, subtitles |
| `--gt-ink-muted` | `#8A877E` | Metadata, placeholders, quiet labels |
| `--gt-border` | `rgba(26, 26, 24, 0.09)` | Default `1px` hairlines |
| `--gt-border-strong` | `rgba(26, 26, 24, 0.22)` | Typographic rules, interactive borders |

### Dark Theme ("Matte Obsidian")

Deep matte obsidian with warm off-white typography and low-glare elevation.

| Token | Value | Role |
|---|---|---|
| `--gt-bg` | `#0D0D0D` | Page and gallery card background |
| `--gt-surface` | `#151514` | Elevated cards, panels, code containers |
| `--gt-surface-subtle` | `#1E1E1C` | Recessed fills, table headers, subtle hover |
| `--gt-ink` | `#EFECE6` | Primary headings and body text |
| `--gt-ink-secondary` | `#9E9B93` | Secondary copy, captions, subtitles |
| `--gt-ink-muted` | `#6E6B64` | Metadata, placeholders, quiet labels |
| `--gt-border` | `rgba(239, 236, 230, 0.09)` | Default `1px` hairlines |
| `--gt-border-strong` | `rgba(239, 236, 230, 0.22)` | Typographic rules, interactive borders |

### Ultra-Muted Gallery Ink Accents

Four desaturated pigments derived directly from the four offset rings of the original Group Therapy emblem.

| Pigment | Light ("Washi") | Dark ("Obsidian") | Semantic Role |
|---|---|---|---|
| **Muted Crimson** | `#A64B4B` | `#C45B5B` | Highlights, constants, focal accents |
| **Muted Pine** | `#4E8A5E` | `#5EA370` | Reactive signals, strings, success states |
| **Muted Indigo** | `#4D66A8` | `#637EC4` | Links, primary actions, Wasm compilation |
| **Muted Plum** | `#7C5C9E` | `#9474B8` | Keywords, snapshots, secondary accents |

### Drop-in CSS Variables

```css
:root,
[data-theme="light"] {
  --gt-bg: #F6F5F1;
  --gt-surface: #FFFFFF;
  --gt-surface-subtle: #ECEAE3;

  --gt-ink: #1A1A18;
  --gt-ink-secondary: #5C5A52;
  --gt-ink-muted: #8A877E;

  --gt-border: rgba(26, 26, 24, 0.09);
  --gt-border-strong: rgba(26, 26, 24, 0.22);

  --gt-crimson: #A64B4B;
  --gt-pine: #4E8A5E;
  --gt-indigo: #4D66A8;
  --gt-plum: #7C5C9E;

  --gt-crimson-tint: rgba(166, 75, 75, 0.09);
  --gt-pine-tint: rgba(78, 138, 94, 0.09);
  --gt-indigo-tint: rgba(77, 102, 168, 0.10);
  --gt-plum-tint: rgba(124, 92, 158, 0.10);
}

@media (prefers-color-scheme: dark) {
  :root:not([data-theme="light"]) {
    --gt-bg: #0D0D0D;
    --gt-surface: #151514;
    --gt-surface-subtle: #1E1E1C;

    --gt-ink: #EFECE6;
    --gt-ink-secondary: #9E9B93;
    --gt-ink-muted: #6E6B64;

    --gt-border: rgba(239, 236, 230, 0.09);
    --gt-border-strong: rgba(239, 236, 230, 0.22);

    --gt-crimson: #C45B5B;
    --gt-pine: #5EA370;
    --gt-indigo: #637EC4;
    --gt-plum: #9474B8;

    --gt-crimson-tint: rgba(196, 91, 91, 0.12);
    --gt-pine-tint: rgba(94, 163, 112, 0.12);
    --gt-indigo-tint: rgba(99, 126, 196, 0.13);
    --gt-plum-tint: rgba(148, 116, 184, 0.13);
  }
}

[data-theme="dark"] {
  --gt-bg: #0D0D0D;
  --gt-surface: #151514;
  --gt-surface-subtle: #1E1E1C;

  --gt-ink: #EFECE6;
  --gt-ink-secondary: #9E9B93;
  --gt-ink-muted: #6E6B64;

  --gt-border: rgba(239, 236, 230, 0.09);
  --gt-border-strong: rgba(239, 236, 230, 0.22);

  --gt-crimson: #C45B5B;
  --gt-pine: #5EA370;
  --gt-indigo: #637EC4;
  --gt-plum: #9474B8;

  --gt-crimson-tint: rgba(196, 91, 91, 0.12);
  --gt-pine-tint: rgba(94, 163, 112, 0.12);
  --gt-indigo-tint: rgba(99, 126, 196, 0.13);
  --gt-plum-tint: rgba(148, 116, 184, 0.13);
}
```

---

## 3. Typography

```css
:root {
  --gt-font-gallery: "Avenir", "Avenir Next", "Hiragino Sans", "Helvetica Neue", sans-serif;
  --gt-font-sans: "Inter", "Helvetica Neue", -apple-system, BlinkMacSystemFont, "Segoe UI", sans-serif;
  --gt-font-serif: "Newsreader", "Vollkorn", Georgia, "Times New Roman", serif;
  --gt-font-mono: "JuliaMono", ui-monospace, SFMono-Regular, Menlo, Consolas, monospace;
}
```

- **Exhibition & mark labels:** `--gt-font-gallery`, light/book weight (`300` to `400`), uppercase with wide tracking (`0.22em` to `0.32em`), paired with a single `1px` hairline rule.
- **Documentation headings and prose:** `--gt-font-sans` (weights `400` and `500`), reading measure `65ch` to `72ch`, line height `1.68`.
- **Code and Julia identifiers:** `--gt-font-mono` with `JuliaMono` for crisp Unicode math.

---

## 4. Spacing (*Ma*), Borders, and Code Blocks

### Spacing Scale (4px Base)

| Token | Value | Typical Use |
|---|---|---|
| `--gt-space-2` | `8px` | Micro gap, inline controls |
| `--gt-space-4` | `16px` | Component padding, tight gutters |
| `--gt-space-6` | `24px` | Card internal padding |
| `--gt-space-8` | `32px` | Column gutters |
| `--gt-space-12` | `48px` | Content block separation |
| `--gt-space-16` | `64px` | Page section rhythm |
| `--gt-space-24` | `96px` | Gallery hero breathing room |

### Code Blocks

```css
pre {
  background: var(--gt-surface);
  color: var(--gt-ink);
  border: 1px solid var(--gt-border);
  border-radius: 10px;
  padding: 1rem 1.25rem;
  font-family: var(--gt-font-mono);
  font-size: 0.875rem;
  line-height: 1.62;
  overflow-x: auto;
}
```

Syntax roles map softly to the four muted gallery inks: keywords in `--gt-plum`, functions and types in `--gt-indigo`, strings in `--gt-pine`, constants in `--gt-crimson`, comments in `--gt-ink-muted`.

---

## 5. Gallery Mark System

All five GroupTherapyOrg marks are generated reproducibly in pure Julia via `CairoMakie` in [`logos/generate_logos.jl`](logos/generate_logos.jl). Each ships in four files: `-light.svg`, `-dark.svg`, `-light.png` (`4x` high-DPI), and `-dark.png` (`4x` high-DPI).

| Asset Base Name | Package | Gossamer Hairline Motif (Upper-Left) | Bottom-Right Label |
|---|---|---|---|
| `grouptherapy` | Organization | Four whisper-thin offset overlapping circles in muted crimson, pine, indigo, and plum | `GROUP` / `THERAPY` |
| `grouptherapy-banner` | Organization Hero | Wide `4:1` gallery poster: four offset rings floating left, vast *ma*, wide-tracked title right | `GROUP THERAPY` |
| `wasmtarget` | `WasmTarget.jl` | Four concentric hairline circles with two delicate orthogonal crosshair ticks | `WASM` / `TARGET` |
| `therapy` | `Therapy.jl` | Four eccentric ripple rings expanding quietly from an offset focal point | `THERAPY` |
| `wasmmakie` | `WasmMakie.jl` | Four phase-shifted damped harmonic hairline waves floating inside a thin circular ring | `WASM` / `MAKIE` |
| `snapshot` | `Snapshot.jl` | Gossamer circular aperture rings framed by four delicate gallery corner crop marks | `SNAPSHOT` |

`SpaceStation.jl` keeps its original logo directly from [`SpaceStation.jl/frontend/img/spacestation.svg`](https://github.com/GroupTherapyOrg/SpaceStation.jl/blob/main/frontend/img/spacestation.svg).

### Light / Dark `<picture>` Pattern

```html
<!-- Hero banner in GitHub README -->
<picture>
  <source media="(prefers-color-scheme: dark)" srcset="https://raw.githubusercontent.com/GroupTherapyOrg/.github/main/assets/logos/grouptherapy-banner-dark.svg">
  <source media="(prefers-color-scheme: light)" srcset="https://raw.githubusercontent.com/GroupTherapyOrg/.github/main/assets/logos/grouptherapy-banner-light.svg">
  <img alt="Group Therapy" src="https://raw.githubusercontent.com/GroupTherapyOrg/.github/main/assets/logos/grouptherapy-banner-light.svg" width="100%">
</picture>

<!-- Gallery square mark (example: WasmTarget.jl) -->
<picture>
  <source media="(prefers-color-scheme: dark)" srcset="https://raw.githubusercontent.com/GroupTherapyOrg/.github/main/assets/logos/wasmtarget-dark.svg">
  <source media="(prefers-color-scheme: light)" srcset="https://raw.githubusercontent.com/GroupTherapyOrg/.github/main/assets/logos/wasmtarget-light.svg">
  <img alt="WasmTarget.jl" src="https://raw.githubusercontent.com/GroupTherapyOrg/.github/main/assets/logos/wasmtarget-light.svg" width="52" height="52">
</picture>
```

### Regenerating Assets

```sh
julia --project=logos logos/generate_logos.jl
```

This regenerates every `.svg`, high-DPI `.png` (`px_per_unit = 4`), and the overview contact sheet at [`assets/logos/contact-sheet.png`](assets/logos/contact-sheet.png).
