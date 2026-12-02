# GroupTherapyOrg Design System

Shared tokens and conventions across `SpaceStation.jl`, `Snapshot.jl`, `Therapy.jl`, `WasmTarget.jl`, `WasmMakie.jl`, and `Vasculature.jl/docs`.

Unified from the production stylesheets already in use across [`SpaceStation.jl/frontend/land.css`](https://github.com/GroupTherapyOrg/SpaceStation.jl/blob/main/frontend/land.css), [`SpaceStation.jl/frontend/themes/`](https://github.com/GroupTherapyOrg/SpaceStation.jl/tree/main/frontend/themes), [`Snapshot.jl/assets/classic-themes.css`](https://github.com/GroupTherapyOrg/Snapshot.jl/blob/main/assets/classic-themes.css), and `Vasculature.jl/docs`.

---

## 1. Surface Elevations (4 Levels)

Every application shell and documentation page uses the same four-level elevation hierarchy established in `SpaceStation.jl/frontend/land.css`:

| Level | Role | Light | Dark | Radius |
|---|---|---|---|---|
| **1. `canvas`** | Page background | `#f8f7f4` / `#f5f5f7` (warm paper) | `#0e0e0d` / `#111110` (obsidian) | `0` |
| **2. `island`** | Panes, sidebars, content panels (with glass hairline edge) | `#ffffff` (or `rgba(255,254,249,0.9)`) | `#161614` / `hsl(0 0% 12%)` | `14px` to `22px` |
| **3. `raised`** | Tiles, active tabs, pills, buttons, code blocks | `#ffffff` + `1px` border | `#1e1e1c` / `#282a32` | `9px` to `14px` |
| **4. `floating`** | Menus, popovers, dialogs, tooltips | `#ffffff` + elevated shadow | `#1f2024` + deep shadow | `14px` |

Focus and active selection use a single `2px` ring (`outline: 2px solid var(--gt-accent)` or `inset 0 0 0 2px var(--gt-accent-ring)`), matching `--land-ring` in `SpaceStation.jl`.

---

## 2. Color Tokens

### Light Mode (Warm Pluto Paper)

| Token | Value | Cross-Repo Equivalent | Role |
|---|---|---|---|
| `--gt-canvas` | `#f8f7f4` | `#f5f5f7` (`Vasculature.jl`), `hsl(42 38% 90%)` (`SpaceStation.jl`) | Page canvas |
| `--gt-island` | `#ffffff` | `--color-base-100` (`classic-light`), `--land-bg` | Primary panel / island surface |
| `--gt-raised` | `#ffffff` | `--land-raised-bg` | Tiles, active tab, buttons |
| `--gt-code-bg` | `#fefbf0` | `hsl(46 90% 98%)` (`--color-base-200`, Pluto cream code bg) | Code blocks & sidebar tint |
| `--gt-ink` | `#1a1a18` | `#2b2822` (`--land-fg`), `hsl(0 0% 25%)` (`classic-light`) | Primary text |
| `--gt-ink-secondary` | `#5c5a52` | `#6a6457` (`--land-muted`) | Secondary copy, captions |
| `--gt-ink-muted` | `#8a877e` | `#767062` (`--land-faint`) | Metadata, rules, placeholders |
| `--gt-border` | `rgba(26, 26, 24, 0.09)` | `rgba(80, 60, 15, 0.11)` (`--land-border`) | Default `1px` hairline |
| `--gt-border-strong` | `rgba(26, 26, 24, 0.22)` | `rgba(80, 60, 15, 0.26)` (`--land-border-strong`) | Dividers, interactive borders |

### Dark Mode (Obsidian / Sumi)

| Token | Value | Cross-Repo Equivalent | Role |
|---|---|---|---|
| `--gt-canvas` | `#0e0e0d` | `#111110` (`Vasculature.jl`), `#0f0f13` (`SpaceStation.jl`) | Page canvas |
| `--gt-island` | `#161614` | `hsl(0 0% 12%)` (`--color-base-100`, `--land-bg`) | Primary panel / island surface |
| `--gt-raised` | `#1f1f1d` | `#282a32` (`--land-raised-bg`) | Tiles, active tab, buttons |
| `--gt-code-bg` | `#282d38` | `hsl(222 16% 19%)` (`--color-base-200`, Pluto dark code bg) | Code blocks |
| `--gt-ink` | `#efece6` | `hsl(230 12% 90%)` (`--land-fg`), `hsl(0 0% 77%)` (`classic-dark`) | Primary text |
| `--gt-ink-secondary` | `#9e9b93` | `hsl(230 8% 68%)` (`--land-muted`) | Secondary copy, captions |
| `--gt-ink-muted` | `#6e6b64` | `hsl(230 7% 60%)` (`--land-faint`) | Metadata, rules, placeholders |
| `--gt-border` | `rgba(239, 236, 230, 0.09)` | `rgba(255, 255, 255, 0.08)` (`--land-border`) | Default `1px` hairline |
| `--gt-border-strong` | `rgba(239, 236, 230, 0.22)` | `rgba(255, 255, 255, 0.22)` (`--land-border-strong`) | Dividers, interactive borders |

### Muted Spectral Accents & Focus Rings

Used for gossamer hairline rings on brand marks, syntax roles, and `2px` focus rings on active controls.

| Role | Light | Dark | Usage |
|---|---|---|---|
| **Indigo (`--gt-accent`)** | `#4D66A8` / `#4864c4` | `#637EC4` / `#9db1f5` | Links, `2px` focus ring, active tab, Wasm ring |
| **Pine (`--gt-pine`)** | `#4E8A5E` | `#5EA370` | Signals, strings, success states |
| **Crimson (`--gt-crimson`)** | `#A64B4B` | `#C45B5B` | Constants, warnings/errors, focal rings |
| **Plum (`--gt-plum`)** | `#7C5C9E` | `#9474B8` | Keywords, snapshot/aperture rings |

### Drop-in CSS Variables

```css
:root,
[data-theme="light"] {
  color-scheme: light;
  --gt-canvas: #f8f7f4;
  --gt-island: #ffffff;
  --gt-raised: #ffffff;
  --gt-code-bg: #fefbf0;

  --gt-ink: #1a1a18;
  --gt-ink-secondary: #5c5a52;
  --gt-ink-muted: #8a877e;

  --gt-border: rgba(26, 26, 24, 0.09);
  --gt-border-strong: rgba(26, 26, 24, 0.22);

  --gt-accent: #4864c4;
  --gt-accent-ring: rgba(72, 100, 196, 0.55);
  --gt-crimson: #A64B4B;
  --gt-pine: #4E8A5E;
  --gt-indigo: #4D66A8;
  --gt-plum: #7C5C9E;

  --gt-island-edge: inset 0 1px 0 #ffffff, 0 0 0 1px var(--gt-border);
  --gt-floating-shadow: 0 0 0 1px var(--gt-border), 0 14px 40px -8px rgba(26, 26, 24, 0.16);
}

@media (prefers-color-scheme: dark) {
  :root:not([data-theme="light"]) {
    color-scheme: dark;
    --gt-canvas: #0e0e0d;
    --gt-island: #161614;
    --gt-raised: #1f1f1d;
    --gt-code-bg: #282d38;

    --gt-ink: #efece6;
    --gt-ink-secondary: #9e9b93;
    --gt-ink-muted: #6e6b64;

    --gt-border: rgba(239, 236, 230, 0.09);
    --gt-border-strong: rgba(239, 236, 230, 0.22);

    --gt-accent: #9db1f5;
    --gt-accent-ring: rgba(157, 177, 245, 0.55);
    --gt-crimson: #C45B5B;
    --gt-pine: #5EA370;
    --gt-indigo: #637EC4;
    --gt-plum: #9474B8;

    --gt-island-edge: inset 0 1px 0 rgba(255, 255, 255, 0.10), 0 0 0 1px var(--gt-border);
    --gt-floating-shadow: inset 0 1px 0 rgba(255, 255, 255, 0.08), 0 16px 44px rgba(0, 0, 0, 0.6);
  }
}

[data-theme="dark"] {
  color-scheme: dark;
  --gt-canvas: #0e0e0d;
  --gt-island: #161614;
  --gt-raised: #1f1f1d;
  --gt-code-bg: #282d38;

  --gt-ink: #efece6;
  --gt-ink-secondary: #9e9b93;
  --gt-ink-muted: #6e6b64;

  --gt-border: rgba(239, 236, 230, 0.09);
  --gt-border-strong: rgba(239, 236, 230, 0.22);

  --gt-accent: #9db1f5;
  --gt-accent-ring: rgba(157, 177, 245, 0.55);
  --gt-crimson: #C45B5B;
  --gt-pine: #5EA370;
  --gt-indigo: #637EC4;
  --gt-plum: #9474B8;

  --gt-island-edge: inset 0 1px 0 rgba(255, 255, 255, 0.10), 0 0 0 1px var(--gt-border);
  --gt-floating-shadow: inset 0 1px 0 rgba(255, 255, 255, 0.08), 0 16px 44px rgba(0, 0, 0, 0.6);
}

:focus-visible {
  outline: 2px solid var(--gt-accent);
  outline-offset: 2px;
}
```

---

## 3. Typography

```css
:root {
  --gt-font-sans: "Inter", -apple-system, BlinkMacSystemFont, "SF Pro Text", "Segoe UI", "Helvetica Neue", sans-serif;
  --gt-font-mono: "JuliaMono", ui-monospace, SFMono-Regular, Menlo, Consolas, "Liberation Mono", monospace;
  --gt-font-serif: "Vollkorn", "Fraunces", Georgia, "Times New Roman", serif;
}
```

- **UI chrome, navigation, and docs headings:** `--gt-font-sans` (`400` body, `500`/`600` headings, `65ch` to `72ch` prose measure, `1.65` line height).
- **Code, terminal output, and Julia identifiers:** `--gt-font-mono` (`JuliaMono` for Unicode operators and math glyphs).
- **Editorial notebook prose (Pluto / `Snapshot.jl`):** `--gt-font-serif` (`Vollkorn` or `Fraunces`).

---

## 4. Spacing, Radii, and Code Blocks

Base spacing grid is `4px` (`4, 8, 10, 12, 16, 24, 32, 48, 64`). `SpaceStation.jl` uses `--land-gap: 10px` between islands, `--land-pad: 12px` inner edge, `--land-row: 28px`, and `--land-strip: 44px`.

```css
pre {
  background: var(--gt-code-bg);
  color: var(--gt-ink);
  border: 1px solid var(--gt-border);
  border-radius: 9px;
  padding: 1rem 1.25rem;
  font-family: var(--gt-font-mono);
  font-size: 0.875rem;
  line-height: 1.6;
  overflow-x: auto;
}
```

---

## 5. Brand Marks

All five GroupTherapyOrg marks are generated reproducibly in pure Julia with `CairoMakie` via [`logos/generate_logos.jl`](logos/generate_logos.jl). Each ships as `-light.svg`, `-dark.svg`, `-light.png` (`4x`), and `-dark.png` (`4x`) on `#F6F5F1` (light) and `#0D0D0D` (dark) square cards with gossamer `1.25pt` to `1.75pt` spectral hairlines.

| Base Name | Package | Hairline Motif | Label |
|---|---|---|---|
| `grouptherapy` | Organization | Four offset overlapping spectral rings | `GROUP` / `THERAPY` |
| `grouptherapy-banner` | Organization Banner | Wide `4:1` banner with four offset rings left and wordmark right | `GROUP THERAPY` |
| `wasmtarget` | `WasmTarget.jl` | Four concentric rings with two orthogonal crosshair ticks | `WASM` / `TARGET` |
| `therapy` | `Therapy.jl` | Four eccentric ripple rings expanding from an offset focus | `THERAPY` |
| `wasmmakie` | `WasmMakie.jl` | Four phase-shifted harmonic waves inside a circular ring | `WASM` / `MAKIE` |
| `snapshot` | `Snapshot.jl` | Circular aperture rings framed by four corner crop marks | `SNAPSHOT` |

`SpaceStation.jl` uses its existing emblem at [`SpaceStation.jl/frontend/img/spacestation.svg`](https://github.com/GroupTherapyOrg/SpaceStation.jl/blob/main/frontend/img/spacestation.svg).

### Light / Dark `<picture>` Usage

```html
<picture>
  <source media="(prefers-color-scheme: dark)" srcset="https://raw.githubusercontent.com/GroupTherapyOrg/.github/main/assets/logos/grouptherapy-banner-dark.svg">
  <source media="(prefers-color-scheme: light)" srcset="https://raw.githubusercontent.com/GroupTherapyOrg/.github/main/assets/logos/grouptherapy-banner-light.svg">
  <img alt="Group Therapy" src="https://raw.githubusercontent.com/GroupTherapyOrg/.github/main/assets/logos/grouptherapy-banner-light.svg" width="100%">
</picture>
```

### Regenerating Assets

```sh
julia --project=logos logos/generate_logos.jl                # all 5 marks, both banners, and contact sheet
julia --project=logos logos/generate_logos.jl --banners-only # banners only
```
