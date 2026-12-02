#!/usr/bin/env julia
#
# Reproducible brand identity & SVG mark generator for GroupTherapyOrg.
#
# Aesthetic benchmark: SpaceStation.jl's luminous radial-gradient planets and
# Snapshot.jl's tactile warm-paper (#FBF8F1) + bold-ink (#211C16) icon craft.
# Every icon uses a transparent background with crisp strokes and rich Julia-family
# colors so it reads cleanly at 32–44px on both GitHub Light and GitHub Dark.
#
# Usage:
#   julia logos/generate_logos.jl
#   julia logos/generate_logos.jl --no-png

const CHROME_CANDIDATES = [
    "/Applications/Google Chrome.app/Contents/MacOS/Google Chrome",
    "/Applications/Chromium.app/Contents/MacOS/Chromium",
    "google-chrome",
    "chromium",
]

function find_chrome()
    for c in CHROME_CANDIDATES
        if isfile(c) || Sys.which(c) !== nothing
            return c
        end
    end
    return nothing
end

# ---------------------------------------------------------------------------
# 1. GroupTherapyOrg — Four Crisp Overlapping Julia-Family Rings (Transparent)
# ---------------------------------------------------------------------------

function svg_grouptherapy()
    return """
<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 100 100" width="100" height="100" role="img" aria-label="Group Therapy">
  <defs>
    <linearGradient id="gt-r" x1="0" y1="0" x2="1" y2="1">
      <stop offset="0" stop-color="#e3564c"/>
      <stop offset="1" stop-color="#b82c24"/>
    </linearGradient>
    <linearGradient id="gt-g" x1="0" y1="0" x2="1" y2="1">
      <stop offset="0" stop-color="#52b83e"/>
      <stop offset="1" stop-color="#287a1a"/>
    </linearGradient>
    <linearGradient id="gt-b" x1="0" y1="0" x2="1" y2="1">
      <stop offset="0" stop-color="#5c7ef2"/>
      <stop offset="1" stop-color="#3150bd"/>
    </linearGradient>
    <linearGradient id="gt-p" x1="0" y1="0" x2="1" y2="1">
      <stop offset="0" stop-color="#ab76cc"/>
      <stop offset="1" stop-color="#7c429e"/>
    </linearGradient>
  </defs>
  <!-- Four confident offset rings, readable on both light and dark backgrounds -->
  <circle cx="44.5" cy="54.0" r="31" fill="none" stroke="url(#gt-g)" stroke-width="5.2"/>
  <circle cx="54.5" cy="55.0" r="31" fill="none" stroke="url(#gt-b)" stroke-width="5.2"/>
  <circle cx="55.5" cy="45.5" r="31" fill="none" stroke="url(#gt-p)" stroke-width="5.2"/>
  <circle cx="45.5" cy="44.5" r="31" fill="none" stroke="url(#gt-r)" stroke-width="5.2"/>
</svg>
"""
end

# ---------------------------------------------------------------------------
# 2. WasmTarget.jl — Tactile Paper-and-Ink Prism Target (Transparent)
# ---------------------------------------------------------------------------

function svg_wasmtarget()
    return """
<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 100 100" width="100" height="100" role="img" aria-label="WasmTarget.jl">
  <defs>
    <radialGradient id="wt-b" cx="0.34" cy="0.30" r="0.82">
      <stop offset="0" stop-color="#7896ff"/>
      <stop offset="0.55" stop-color="#4063D8"/>
      <stop offset="1" stop-color="#223b94"/>
    </radialGradient>
    <radialGradient id="wt-r" cx="0.34" cy="0.30" r="0.82">
      <stop offset="0" stop-color="#f79287"/>
      <stop offset="0.55" stop-color="#CB3C33"/>
      <stop offset="1" stop-color="#7e1e18"/>
    </radialGradient>
    <radialGradient id="wt-s" cx="0.5" cy="0.5" r="0.5">
      <stop offset="0" stop-color="#b8ceff"/>
      <stop offset="1" stop-color="#4063D8"/>
    </radialGradient>
  </defs>
  <!-- Tactile crosshair tabs in warm paper + bold ink so they pop on light and dark -->
  <rect x="44.5" y="5"  width="11" height="16" rx="5.5" fill="#FBF8F1" stroke="#211C16" stroke-width="4.2"/>
  <rect x="44.5" y="79" width="11" height="16" rx="5.5" fill="#FBF8F1" stroke="#211C16" stroke-width="4.2"/>
  <rect x="5"  y="44.5" width="16" height="11" rx="5.5" fill="#FBF8F1" stroke="#211C16" stroke-width="4.2"/>
  <rect x="79" y="44.5" width="16" height="11" rx="5.5" fill="#FBF8F1" stroke="#211C16" stroke-width="4.2"/>

  <!-- Outer warm-paper ring -->
  <circle cx="50" cy="50" r="36" fill="#FBF8F1" stroke="#211C16" stroke-width="4.8"/>
  <!-- Rich Julia Indigo target band -->
  <circle cx="50" cy="50" r="26" fill="url(#wt-b)" stroke="#211C16" stroke-width="4.2"/>
  <!-- Inner warm-paper separator -->
  <circle cx="50" cy="50" r="16.5" fill="#FBF8F1" stroke="#211C16" stroke-width="3.6"/>
  <!-- Luminous Julia Coral center core -->
  <circle cx="50" cy="50" r="9.5" fill="url(#wt-r)" stroke="#211C16" stroke-width="3.0"/>
  <!-- Specular glint -->
  <circle cx="47.2" cy="47.2" r="2.3" fill="#FBF8F1" opacity="0.92"/>
  <!-- Small SpaceStation-family sparkle -->
  <path d="M84 14 L85.4 19.2 L90.6 20.6 L85.4 22 L84 27.2 L82.6 22 L77.4 20.6 L82.6 19.2 Z" fill="url(#wt-s)"/>
</svg>
"""
end

# ---------------------------------------------------------------------------
# 3. Therapy.jl — Tactile Floating Island & Reactive Signal Spark (Transparent)
# ---------------------------------------------------------------------------

function svg_therapy()
    return """
<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 100 100" width="100" height="100" role="img" aria-label="Therapy.jl">
  <defs>
    <radialGradient id="th-g" cx="0.38" cy="0.25" r="0.85">
      <stop offset="0" stop-color="#8fe07d"/>
      <stop offset="0.52" stop-color="#389826"/>
      <stop offset="1" stop-color="#1b5812"/>
    </radialGradient>
    <radialGradient id="th-p" cx="0.35" cy="0.30" r="0.82">
      <stop offset="0" stop-color="#c9bff5"/>
      <stop offset="0.55" stop-color="#8b7fd4"/>
      <stop offset="1" stop-color="#5346a3"/>
    </radialGradient>
    <clipPath id="th-card-clip">
      <rect x="13" y="15" width="74" height="72" rx="15"/>
    </clipPath>
  </defs>

  <!-- Tactile warm-paper card base matching Snapshot's craft -->
  <rect x="13" y="15" width="74" height="72" rx="15" fill="#FBF8F1"/>

  <!-- Interior clipped cleanly to the rounded card -->
  <g clip-path="url(#th-card-clip)">
    <!-- Soft sky signal ripples radiating from the reactive orb -->
    <circle cx="64" cy="35" r="18" fill="none" stroke="#8b7fd4" stroke-width="3.6" opacity="0.55"/>
    <circle cx="64" cy="35" r="29" fill="none" stroke="#4063D8" stroke-width="3.2" opacity="0.34"/>

    <!-- Subtle water/horizon band -->
    <path d="M10 69 Q30 62 50 67 T92 64 L92 92 L10 92 Z" fill="#4063D8" opacity="0.20"/>

    <!-- Luminous Julia-Green floating island wave -->
    <path d="M10 66 C24 44, 48 44, 62 60 C72 70, 82 68, 92 62 L92 92 L10 92 Z"
          fill="url(#th-g)" stroke="#211C16" stroke-width="4.6" stroke-linejoin="round"/>
  </g>

  <!-- Crisp outer card stroke over clipped content -->
  <rect x="13" y="15" width="74" height="72" rx="15" fill="none" stroke="#211C16" stroke-width="5"/>

  <!-- Luminous lavender signal orb perched above the island -->
  <circle cx="64" cy="35" r="10.5" fill="url(#th-p)" stroke="#211C16" stroke-width="3.8"/>
  <circle cx="61.0" cy="32.0" r="2.6" fill="#FBF8F1" opacity="0.92"/>

  <!-- Playful 4-point signal spark -->
  <path d="M84 9 L85.5 14.5 L91 16 L85.5 17.5 L84 23 L82.5 17.5 L77 16 L82.5 14.5 Z" fill="#8b7fd4"/>
</svg>
"""
end

# ---------------------------------------------------------------------------
# 4. WasmMakie.jl — Tactile Mini-Plot Card with Bold Curve & Glowing Dots
# ---------------------------------------------------------------------------

function svg_wasmmakie()
    return """
<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 100 100" width="100" height="100" role="img" aria-label="WasmMakie.jl">
  <defs>
    <radialGradient id="wm-g" cx="0.34" cy="0.30" r="0.82">
      <stop offset="0" stop-color="#8fe07d"/>
      <stop offset="0.55" stop-color="#389826"/>
      <stop offset="1" stop-color="#1a5312"/>
    </radialGradient>
    <radialGradient id="wm-r" cx="0.34" cy="0.30" r="0.82">
      <stop offset="0" stop-color="#f79287"/>
      <stop offset="0.55" stop-color="#CB3C33"/>
      <stop offset="1" stop-color="#761a14"/>
    </radialGradient>
    <radialGradient id="wm-p" cx="0.34" cy="0.30" r="0.82">
      <stop offset="0" stop-color="#d3a6e8"/>
      <stop offset="0.55" stop-color="#9558B2"/>
      <stop offset="1" stop-color="#4f2668"/>
    </radialGradient>
  </defs>

  <!-- Tactile warm-paper plot card matching Snapshot's exact border craft -->
  <rect x="11" y="13" width="78" height="74" rx="14" fill="#FBF8F1" stroke="#211C16" stroke-width="5"/>

  <!-- Subtle notebook gridlines -->
  <line x1="25" y1="36" x2="77" y2="36" stroke="#211C16" stroke-width="1.8" opacity="0.12"/>
  <line x1="25" y1="53" x2="77" y2="53" stroke="#211C16" stroke-width="1.8" opacity="0.12"/>
  <line x1="43" y1="25" x2="43" y2="71" stroke="#211C16" stroke-width="1.8" opacity="0.12"/>
  <line x1="61" y1="25" x2="61" y2="71" stroke="#211C16" stroke-width="1.8" opacity="0.12"/>

  <!-- Soft tinted area under the main curve -->
  <path d="M26 65 C34 64, 37 32, 47 32 C57 32, 60 54, 75 41 L75 71 L26 71 Z"
        fill="#4063D8" opacity="0.14"/>

  <!-- Crisp L-axes -->
  <path d="M25 26 L25 71 L77 71" fill="none" stroke="#211C16" stroke-width="4.2"
        stroke-linecap="round" stroke-linejoin="round"/>

  <!-- Secondary smooth Julia-Crimson curve -->
  <path d="M26 67 C38 66, 48 56, 59 42 C66 34, 71 31, 76 32" fill="none"
        stroke="#CB3C33" stroke-width="4.2" stroke-linecap="round" opacity="0.88"/>

  <!-- Primary bold Julia-Indigo curve -->
  <path d="M26 65 C34 64, 37 32, 47 32 C57 32, 60 54, 75 41" fill="none"
        stroke="#4063D8" stroke-width="4.8" stroke-linecap="round"/>

  <!-- Three crisp glowing Julia-palette data dots -->
  <circle cx="33" cy="61" r="6.0" fill="url(#wm-g)" stroke="#211C16" stroke-width="2.8"/>
  <circle cx="47" cy="32" r="6.4" fill="url(#wm-r)" stroke="#211C16" stroke-width="2.8"/>
  <circle cx="72" cy="43" r="6.0" fill="url(#wm-p)" stroke="#211C16" stroke-width="2.8"/>
</svg>
"""
end

# ---------------------------------------------------------------------------
# 5. Snapshot.jl — Exact Real Snapshot favicon.svg (Transparent)
# ---------------------------------------------------------------------------

function svg_snapshot()
    canonical = "/Users/daleblack/Documents/dev/GroupTherapyOrg/snapshot/app/static/favicon.svg"
    if isfile(canonical)
        return read(canonical, String)
    end
    return """
<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 100 100" width="100" height="100" role="img" aria-label="Snapshot">
  <style>
    .accent { fill: #8b7fd4; }
    @media (prefers-color-scheme: dark) { .accent { fill: #9a8fcf; } }
  </style>
  <g transform="translate(-3 0)">
    <rect x="18" y="15" width="50" height="50" rx="9" fill="#FBF8F1" stroke="#211C16" stroke-width="5"/>
    <rect x="28" y="25" width="50" height="50" rx="9" fill="#FBF8F1" stroke="#211C16" stroke-width="5"/>
    <rect class="accent" x="38" y="35" width="50" height="50" rx="9" fill="#8b7fd4" stroke="#211C16" stroke-width="5"/>
    <circle cx="63" cy="60" r="9" fill="#FBF8F1"/>
  </g>
</svg>
"""
end

# ---------------------------------------------------------------------------
# 6. Organization Hero Banners (1200 x 280, Light & Dark)
# ---------------------------------------------------------------------------

function svg_banner(theme::Symbol)
    is_dark = (theme == :dark)
    bg      = is_dark ? "#0e0e0d" : "#f8f7f4"
    border  = is_dark ? "rgba(239,236,230,0.12)" : "rgba(26,26,24,0.10)"
    title   = is_dark ? "#f3f1ec" : "#1a1a18"
    sub     = is_dark ? "#a9a69d" : "#4f4d46"
    rule    = is_dark ? "rgba(239,236,230,0.18)" : "rgba(26,26,24,0.16)"
    r_col   = is_dark ? "#e35b52" : "#cb3c33"
    g_col   = is_dark ? "#54bd42" : "#389826"
    b_col   = is_dark ? "#6688f5" : "#4063d8"
    p_col   = is_dark ? "#b07bd1" : "#9558b2"

    return """
<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 1200 280" width="1200" height="280" role="img" aria-label="Group Therapy: Julia to WebAssembly, Full-Stack Web Apps, Pluto Tools">
  <rect x="1" y="1" width="1198" height="278" rx="6" fill="$(bg)" stroke="$(border)" stroke-width="1.5"/>

  <!-- Crisp, high-readability Group Therapy overlapping-rings emblem -->
  <g transform="translate(88, 52) scale(1.76)">
    <circle cx="44.5" cy="54.0" r="31" fill="none" stroke="$(g_col)" stroke-width="3.6"/>
    <circle cx="54.5" cy="55.0" r="31" fill="none" stroke="$(b_col)" stroke-width="3.6"/>
    <circle cx="55.5" cy="45.5" r="31" fill="none" stroke="$(p_col)" stroke-width="3.6"/>
    <circle cx="45.5" cy="44.5" r="31" fill="none" stroke="$(r_col)" stroke-width="3.6"/>
  </g>

  <!-- Clean bold typography with generous breathing room -->
  <text x="348" y="128"
        font-family="Inter, -apple-system, BlinkMacSystemFont, 'Segoe UI', Helvetica, Arial, sans-serif"
        font-size="56" font-weight="650" letter-spacing="-0.025em"
        fill="$(title)">Group Therapy</text>

  <line x1="348" y1="154" x2="896" y2="154" stroke="$(rule)" stroke-width="1.2"/>

  <text x="348" y="188"
        font-family="Inter, -apple-system, BlinkMacSystemFont, 'Segoe UI', Helvetica, Arial, sans-serif"
        font-size="19.5" font-weight="500" letter-spacing="0.01em"
        fill="$(sub)">Julia to WebAssembly  ·  Full-Stack Web Apps  ·  Pluto Tools</text>
</svg>
"""
end

# ---------------------------------------------------------------------------
# Headless Chrome Rasterizer (Banners + GitHub Light & Dark Contact Sheet)
# ---------------------------------------------------------------------------

function rasterize_html(chrome::String, html::String, out_png::String, w::Int, h::Int)
    mktempdir() do tmp
        html_path = joinpath(tmp, "preview.html")
        write(html_path, html)
        cmd = Cmd([
            chrome,
            "--headless=new",
            "--disable-gpu",
            "--hide-scrollbars",
            "--force-device-scale-factor=2",
            "--window-size=$(w),$(h)",
            "--screenshot=$(out_png)",
            "file://$(html_path)",
        ])
        run(pipeline(cmd, stdout = devnull, stderr = devnull))
    end
end

function render_contact_sheet(chrome::String, out_dir::String)
    spacestation_path = "/Users/daleblack/Documents/dev/GroupTherapyOrg/SpaceStation.jl/frontend/img/spacestation.svg"
    spacestation_svg  = isfile(spacestation_path) ? read(spacestation_path, String) : ""

    marks = [
        ("GroupTherapyOrg", "grouptherapy.svg", read(joinpath(out_dir, "grouptherapy.svg"), String)),
        ("WasmTarget.jl",   "wasmtarget.svg",   read(joinpath(out_dir, "wasmtarget.svg"), String)),
        ("Therapy.jl",      "therapy.svg",      read(joinpath(out_dir, "therapy.svg"), String)),
        ("WasmMakie.jl",    "wasmmakie.svg",    read(joinpath(out_dir, "wasmmakie.svg"), String)),
        ("Snapshot.jl",     "snapshot.svg",     read(joinpath(out_dir, "snapshot.svg"), String)),
        ("SpaceStation.jl", "spacestation.svg", spacestation_svg),
    ]

    function row_cards(mode::String)
        buf = IOBuffer()
        for (idx, (name, file, raw_svg)) in enumerate(marks)
            # Namespace gradient/clip IDs per mode+card so inline SVGs never collide
            ns = "$(mode)$(idx)_"
            svg = replace(raw_svg, r"<\?xml[^>]*\?>" => "")
            svg = replace(svg, r"id=\"([^\"]+)\"" => SubstitutionString("id=\"$(ns)\\1\""))
            svg = replace(svg, r"url\(#([^\)]+)\)" => SubstitutionString("url(#$(ns)\\1)"))
            println(buf, """
            <div class="card">
              <div class="sizes">
                <div class="lg">$(svg)</div>
                <div class="sm">$(svg)</div>
              </div>
              <div class="label">$(name)</div>
              <div class="sub">$(file)</div>
            </div>
            """)
        end
        return String(take!(buf))
    end

    banner_light = read(joinpath(out_dir, "grouptherapy-banner-light.svg"), String)
    banner_dark  = read(joinpath(out_dir, "grouptherapy-banner-dark.svg"), String)

    html = """
<!DOCTYPE html>
<html>
<head>
<meta charset="utf-8">
<style>
  * { box-sizing: border-box; margin: 0; padding: 0; }
  body {
    width: 1400px;
    font-family: Inter, -apple-system, BlinkMacSystemFont, "Segoe UI", Helvetica, Arial, sans-serif;
    -webkit-font-smoothing: antialiased;
  }
  .panel {
    padding: 30px 44px 36px;
  }
  .light {
    background: #ffffff;
    color: #1a1a18;
    border-bottom: 1px solid #d8d6ce;
  }
  .dark {
    background: #0d1117;
    color: #efece6;
  }
  .kicker {
    font-family: ui-monospace, SFMono-Regular, Menlo, monospace;
    font-size: 11px;
    letter-spacing: 0.08em;
    text-transform: uppercase;
    opacity: 0.58;
    margin-bottom: 16px;
  }
  .banner-wrap {
    margin-bottom: 24px;
  }
  .banner-wrap svg {
    width: 100%;
    height: auto;
    display: block;
  }
  .grid {
    display: grid;
    grid-template-columns: repeat(6, 1fr);
    gap: 16px;
  }
  .card {
    border-radius: 6px;
    padding: 18px 14px 14px;
    display: flex;
    flex-direction: column;
    align-items: center;
    text-align: center;
  }
  .light .card {
    background: #f8f7f4;
    border: 1px solid rgba(26, 26, 24, 0.10);
  }
  .dark .card {
    background: #161b22;
    border: 1px solid rgba(239, 236, 230, 0.10);
  }
  .sizes {
    display: flex;
    align-items: flex-end;
    justify-content: center;
    gap: 14px;
    height: 84px;
    margin-bottom: 14px;
  }
  .lg svg { width: 76px; height: 76px; display: block; }
  .sm svg { width: 36px; height: 36px; display: block; }
  .label {
    font-size: 13px;
    font-weight: 600;
    margin-bottom: 3px;
  }
  .sub {
    font-family: ui-monospace, SFMono-Regular, Menlo, monospace;
    font-size: 10.5px;
    opacity: 0.58;
  }
</style>
</head>
<body>
  <section class="panel light">
    <div class="kicker">GitHub Light Mode (#ffffff / #f8f7f4) · 76px + 36px README Preview</div>
    <div class="banner-wrap">$(banner_light)</div>
    <div class="grid">$(row_cards("L"))</div>
  </section>
  <section class="panel dark">
    <div class="kicker">GitHub Dark Mode (#0d1117 / #161b22) · 76px + 36px README Preview</div>
    <div class="banner-wrap">$(banner_dark)</div>
    <div class="grid">$(row_cards("D"))</div>
  </section>
</body>
</html>
"""
    rasterize_html(chrome, html, joinpath(out_dir, "contact-sheet.png"), 1400, 1210)
end

function render_banner_png(chrome::String, svg_path::String, png_path::String)
    svg = read(svg_path, String)
    html = """
<!DOCTYPE html>
<html><head><meta charset="utf-8"><style>
  html, body { margin: 0; padding: 0; background: transparent; overflow: hidden; }
  svg { display: block; width: 1200px; height: 280px; }
</style></head><body>$(svg)</body></html>
"""
    rasterize_html(chrome, html, png_path, 1200, 280)
end

# ---------------------------------------------------------------------------
# Main Entrypoint
# ---------------------------------------------------------------------------

function main(args::Vector{String} = ARGS)
    no_png = "--no-png" in args
    repo_root = normpath(joinpath(@__DIR__, ".."))
    out_dir = joinpath(repo_root, "assets", "logos")
    mkpath(out_dir)

    println("Generating GroupTherapyOrg brand SVGs in: ", out_dir)

    assets = [
        ("grouptherapy.svg",              svg_grouptherapy()),
        ("wasmtarget.svg",                svg_wasmtarget()),
        ("therapy.svg",                   svg_therapy()),
        ("wasmmakie.svg",                 svg_wasmmakie()),
        ("snapshot.svg",                  svg_snapshot()),
        ("grouptherapy-banner-light.svg", svg_banner(:light)),
        ("grouptherapy-banner-dark.svg",  svg_banner(:dark)),
    ]

    for (filename, content) in assets
        write(joinpath(out_dir, filename), content)
        println("  ✓ ", filename)
    end

    if !no_png
        chrome = find_chrome()
        if chrome !== nothing
            render_banner_png(chrome, joinpath(out_dir, "grouptherapy-banner-light.svg"),
                              joinpath(out_dir, "grouptherapy-banner-light.png"))
            render_banner_png(chrome, joinpath(out_dir, "grouptherapy-banner-dark.svg"),
                              joinpath(out_dir, "grouptherapy-banner-dark.png"))
            render_contact_sheet(chrome, out_dir)
            println("  ✓ grouptherapy-banner-{light,dark}.png")
            println("  ✓ contact-sheet.png")
        else
            @warn "Headless Chrome/Chromium not found; skipped PNG contact sheet rasterization."
        end
    end
    println("Done.")
end

if abspath(PROGRAM_FILE) == @__FILE__
    main()
end
