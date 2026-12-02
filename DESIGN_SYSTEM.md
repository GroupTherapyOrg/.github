# GroupTherapyOrg Design System

Shared tokens and conventions across `SpaceStation.jl`, `Snapshot.jl`, `Therapy.jl`, `WasmTarget.jl`, `WasmMakie.jl`, and `Vasculature.jl/docs`.

Unified from the stylesheets in [`SpaceStation.jl/frontend/land.css`](https://github.com/GroupTherapyOrg/SpaceStation.jl/blob/main/frontend/land.css), [`SpaceStation.jl/frontend/themes/`](https://github.com/GroupTherapyOrg/SpaceStation.jl/tree/main/frontend/themes), [`Snapshot.jl/assets/classic-themes.css`](https://github.com/GroupTherapyOrg/Snapshot.jl/blob/main/assets/classic-themes.css), and `Vasculature.jl/docs`.

---

## 1. Architectural Restraint & Surfaces

GroupTherapyOrg interfaces favor flat, sharp structural hierarchy over ornamental containers:

- **Sharp `4px` to `6px` radii** across panels, buttons, inputs, code blocks, and popovers. Avoid large pill radii on structural containers.
- **Flat `1px` hairline divisions** (`1px solid var(--gt-border)`) to separate panes, sidebars, headers, and list rows.
- **No cluttered nested cards and no stacked drop shadows.** Content sits directly on the canvas or a single primary surface separated by hairlines. Only true floating overlays (menus, dialogs, tooltips) carry a single minimal shadow.
- **Crisp `2px` focus rings** (`outline: 2px solid var(--gt-accent); outline-offset: 2px;`) on active and keyboard-focused controls.

| Surface | Role | Light | Dark | Radius |
|---|---|---|---|---|
| **`canvas`** | Page background | `#f8f7f4` (Pluto warm paper) | `#0e0e0d` (matte sumi) | `0` |
| **`surface`** | Primary panels, sidebars, panes separated by `1px` hairlines | `#ffffff` | `#161614` | `4px` to `6px` |
| **`raised`** | Active tabs, buttons, inputs, code blocks | `#ffffff` + `1px` border | `#1e1e1c` + `1px` border | `4px` to `6px` |
| **`floating`** | Menus, popovers, dialogs, tooltips | `#ffffff` + `1px` border + subtle shadow | `#1f2024` + `1px` border + deep shadow | `6px` |

---

## 2. Color Tokens

### Light Mode (Pluto Warm Paper)

| Token | Value | Cross-Repo Reference | Role |
|---|---|---|---|
| `--gt-canvas` | `#f8f7f4` | `#f5f5f7` (`Vasculature.jl`), `hsl(42 38% 90%)` (`SpaceStation.jl`) | Page canvas |
| `--gt-surface` | `#ffffff` | `--color-base-100` (`classic-light`), `--land-bg` | Primary panel surface |
| `--gt-raised` | `#ffffff` | `--land-raised-bg` | Active tab, buttons, inputs |
| `--gt-code-bg` | `#fefbf0` | `hsl(46 90% 98%)` (`--color-base-200`, Pluto cream code bg) | Code blocks & inline code |
| `--gt-ink` | `#1a1a18` | `#2b2822` (`--land-fg`), `hsl(0 0% 25%)` (`classic-light`) | Primary text |
| `--gt-ink-secondary` | `#5c5a52` | `#6a6457` (`--land-muted`) | Secondary copy, captions |
| `--gt-ink-muted` | `#8a877e` | `#767062` (`--land-faint`) | Metadata, rules, placeholders |
| `--gt-border` | `rgba(26, 26, 24, 0.10)` | `rgba(80, 60, 15, 0.11)` (`--land-border`) | Default `1px` hairline division |
| `--gt-border-strong` | `rgba(26, 26, 24, 0.22)` | `rgba(80, 60, 15, 0.26)` (`--land-border-strong`) | Interactive borders & active rules |

### Dark Mode (Matte Sumi)

| Token | Value | Cross-Repo Reference | Role |
|---|---|---|---|
| `--gt-canvas` | `#0e0e0d` | `#111110` (`Vasculature.jl`), `#0f0f13` (`SpaceStation.jl`) | Page canvas |
| `--gt-surface` | `#161614` | `hsl(0 0% 12%)` (`--color-base-100`, `--land-bg`) | Primary panel surface |
| `--gt-raised` | `#1e1e1c` | `#282a32` (`--land-raised-bg`) | Active tab, buttons, inputs |
| `--gt-code-bg` | `#282d38` | `hsl(222 16% 19%)` (`--color-base-200`, Pluto dark code bg) | Code blocks & inline code |
| `--gt-ink` | `#efece6` | `hsl(230 12% 90%)` (`--land-fg`), `hsl(0 0% 77%)` (`classic-dark`) | Primary text |
| `--gt-ink-secondary` | `#9e9b93` | `hsl(230 8% 68%)` (`--land-muted`) | Secondary copy, captions |
| `--gt-ink-muted` | `#6e6b64` | `hsl(230 7% 60%)` (`--land-faint`) | Metadata, rules, placeholders |
| `--gt-border` | `rgba(239, 236, 230, 0.10)` | `rgba(255, 255, 255, 0.08)` (`--land-border`) | Default `1px` hairline division |
| `--gt-border-strong` | `rgba(239, 236, 230, 0.22)` | `rgba(255, 255, 255, 0.22)` (`--land-border-strong`) | Interactive borders & active rules |

### Muted Spectral Accents & Focus Rings

Used for gossamer hairline brand marks, syntax roles, and `2px` focus rings on active controls.

| Role | Light | Dark | Usage |
|---|---|---|---|
| **Indigo (`--gt-accent`)** | `#4D66A8` / `#4864c4` | `#637EC4` / `#9db1f5` | Links, `2px` focus ring, active tab, Wasm accents |
| **Pine (`--gt-pine`)** | `#4E8A5E` | `#5EA370` | Signals, strings, success states |
| **Crimson (`--gt-crimson`)** | `#A64B4B` | `#C45B5B` | Constants, warnings/errors, focal rings |
| **Plum (`--gt-plum`)** | `#7C5C9E` | `#9474B8` | Keywords, Snapshot frame accent |

### Drop-in CSS Variables

```css
:root,
[data-theme="light"] {
  color-scheme: light;
  --gt-canvas: #f8f7f4;
  --gt-surface: #ffffff;
  --gt-raised: #ffffff;
  --gt-code-bg: #fefbf0;

  --gt-ink: #1a1a18;
  --gt-ink-secondary: #5c5a52;
  --gt-ink-muted: #8a877e;

  --gt-border: rgba(26, 26, 24, 0.10);
  --gt-border-strong: rgba(26, 26, 24, 0.22);

  --gt-accent: #4864c4;
  --gt-accent-ring: rgba(72, 100, 196, 0.55);
  --gt-crimson: #A64B4B;
  --gt-pine: #4E8A5E;
  --gt-indigo: #4D66A8;
  --gt-plum: #7C5C9E;

  --gt-radius-sm: 4px;
  --gt-radius-md: 6px;
  --gt-floating-shadow: 0 0 0 1px var(--gt-border), 0 8px 24px -6px rgba(26, 26, 24, 0.12);
}

@media (prefers-color-scheme: dark) {
  :root:not([data-theme="light"]) {
    color-scheme: dark;
    --gt-canvas: #0e0e0d;
    --gt-surface: #161614;
    --gt-raised: #1e1e1c;
    --gt-code-bg: #282d38;

    --gt-ink: #efece6;
    --gt-ink-secondary: #9e9b93;
    --gt-ink-muted: #6e6b64;

    --gt-border: rgba(239, 236, 230, 0.10);
    --gt-border-strong: rgba(239, 236, 230, 0.22);

    --gt-accent: #9db1f5;
    --gt-accent-ring: rgba(157, 177, 245, 0.55);
    --gt-crimson: #C45B5B;
    --gt-pine: #5EA370;
    --gt-indigo: #637EC4;
    --gt-plum: #9474B8;

    --gt-floating-shadow: 0 0 0 1px var(--gt-border), 0 12px 32px rgba(0, 0, 0, 0.5);
  }
}

[data-theme="dark"] {
  color-scheme: dark;
  --gt-canvas: #0e0e0d;
  --gt-surface: #161614;
  --gt-raised: #1e1e1c;
  --gt-code-bg: #282d38;

  --gt-ink: #efece6;
  --gt-ink-secondary: #9e9b93;
  --gt-ink-muted: #6e6b64;

  --gt-border: rgba(239, 236, 230, 0.10);
  --gt-border-strong: rgba(239, 236, 230, 0.22);

  --gt-accent: #9db1f5;
  --gt-accent-ring: rgba(157, 177, 245, 0.55);
  --gt-crimson: #C45B5B;
  --gt-pine: #5EA370;
  --gt-indigo: #637EC4;
  --gt-plum: #9474B8;

  --gt-floating-shadow: 0 0 0 1px var(--gt-border), 0 12px 32px rgba(0, 0, 0, 0.5);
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
  --gt-font-serif: "Vollkorn", Georgia, "Times New Roman", serif;
}
```

- **UI chrome, navigation, and docs headings:** `--gt-font-sans` (crisp neutral sans: `400` body, `500`/`600` headings, `65ch` to `72ch` prose measure, `1.65` line height).
- **Code, terminal output, and Julia identifiers:** `--gt-font-mono` (`JuliaMono` for Unicode operators and mathematical glyphs).
- **Pluto and `Snapshot.jl` notebook prose:** `--gt-font-serif` (`Vollkorn`).

---

## 4. Spacing, Hairline Divisions, and Code Blocks

Base spacing grid is `4px` (`4, 8, 12, 16, 24, 32, 48, 64`). Separate layout regions with flat `1px solid var(--gt-border)` hairlines instead of wrapping sections inside nested bordered cards.

```css
.gt-section + .gt-section {
  border-top: 1px solid var(--gt-border);
  padding-top: 1.5rem;
}

pre {
  background: var(--gt-code-bg);
  color: var(--gt-ink);
  border: 1px solid var(--gt-border);
  border-radius: var(--gt-radius-md);
  padding: 1rem 1.25rem;
  font-family: var(--gt-font-mono);
  font-size: 0.875rem;
  line-height: 1.6;
  overflow-x: auto;
}
```

---

## 5. Brand Marks

While page layouts stay flat, quiet, and architectural (`4px` to `6px` radii, flat `1px` hairlines), package icon marks follow the playful, tactile craft of `SpaceStation.jl` and `Snapshot.jl`: transparent backgrounds, warm `#FBF8F1` paper shapes with crisp `#211C16` strokes, and luminous Julia-family colors that read immediately at `32px` to `44px` on both light and dark surfaces.

All icons and org banners are generated reproducibly via [`logos/generate_logos.jl`](logos/generate_logos.jl) (pure Julia, zero external packages).

| File | Package | Motif |
|---|---|---|
| [`assets/logos/grouptherapy.svg`](assets/logos/grouptherapy.svg) | Organization | Four overlapping Julia-family rings (transparent) |
| [`assets/logos/grouptherapy-banner-light.svg`](assets/logos/grouptherapy-banner-light.svg) / [`-dark.svg`](assets/logos/grouptherapy-banner-dark.svg) | Organization Banner | Wide `1200x280` banner with overlapping rings and bold wordmark |
| [`assets/logos/wasmtarget.svg`](assets/logos/wasmtarget.svg) | `WasmTarget.jl` | Warm-paper & ink crosshair target with indigo band and coral core |
| [`assets/logos/therapy.svg`](assets/logos/therapy.svg) | `Therapy.jl` | Tactile warm-paper tile with luminous green island, signal ripples, and lavender orb |
| [`assets/logos/wasmmakie.svg`](assets/logos/wasmmakie.svg) | `WasmMakie.jl` | Mini warm-paper plot card with crisp L-axes, bold curves, and three glowing data dots |
| [`assets/logos/snapshot.svg`](assets/logos/snapshot.svg) | `Snapshot.jl` | Canonical `Snapshot` stacked warm-paper cards with lavender front card and shutter dot |
| [`SpaceStation.jl/frontend/img/spacestation.svg`](https://github.com/GroupTherapyOrg/SpaceStation.jl/blob/main/frontend/img/spacestation.svg) | `SpaceStation.jl` | Canonical three luminous Julia-family planet spheres with blue star twinkles |

### Light / Dark `<picture>` Banner Usage

```html
<picture>
  <source media="(prefers-color-scheme: dark)" srcset="https://raw.githubusercontent.com/GroupTherapyOrg/.github/main/assets/logos/grouptherapy-banner-dark.svg">
  <source media="(prefers-color-scheme: light)" srcset="https://raw.githubusercontent.com/GroupTherapyOrg/.github/main/assets/logos/grouptherapy-banner-light.svg">
  <img alt="Group Therapy" src="https://raw.githubusercontent.com/GroupTherapyOrg/.github/main/assets/logos/grouptherapy-banner-light.svg" width="100%">
</picture>
```

### Regenerating Assets

```sh
julia logos/generate_logos.jl          # all transparent SVGs, banners, and contact-sheet.png
julia logos/generate_logos.jl --no-png # SVGs only
```
