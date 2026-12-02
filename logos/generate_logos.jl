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
  <!-- Four gently organic, asymmetrically drifted rings with varied radii -->
  <circle cx="42.8" cy="54.6" r="29.2" fill="none" stroke="url(#gt-g)" stroke-width="3.8"/>
  <circle cx="55.6" cy="52.4" r="32.2" fill="none" stroke="url(#gt-b)" stroke-width="3.8"/>
  <circle cx="52.4" cy="43.2" r="30.0" fill="none" stroke="url(#gt-p)" stroke-width="3.8"/>
  <circle cx="46.4" cy="47.0" r="31.0" fill="none" stroke="url(#gt-r)" stroke-width="3.8"/>
</svg>
"""
end

# ---------------------------------------------------------------------------
# 2. WasmTarget.jl — Clean 3-Ring Tactile Target (Snapshot-Level Simplicity)
# ---------------------------------------------------------------------------

function svg_wasmtarget()
    return """
<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 100 100" width="100" height="100" role="img" aria-label="WasmTarget.jl">
  <circle cx="50" cy="50" r="37" fill="#FBF8F1" stroke="#211C16" stroke-width="5"/>
  <circle cx="50" cy="50" r="24" fill="#4063D8" stroke="#211C16" stroke-width="5"/>
  <circle cx="50" cy="50" r="10.5" fill="#CB3C33" stroke="#211C16" stroke-width="4.5"/>
</svg>
"""
end

# ---------------------------------------------------------------------------
# 3. Therapy.jl — Simple Tactile Island & Signal Orb (3 Primitives)
# ---------------------------------------------------------------------------

function svg_therapy()
    return """
<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 100 100" width="100" height="100" role="img" aria-label="Therapy.jl">
  <circle cx="71" cy="27" r="11.5" fill="#FBF8F1" stroke="#211C16" stroke-width="5"/>
  <path d="M21 67 A26 26 0 0 1 73 67 Z" fill="#4aa34e" stroke="#211C16" stroke-width="5" stroke-linejoin="round"/>
  <rect x="13" y="63" width="74" height="18" rx="9" fill="#FBF8F1" stroke="#211C16" stroke-width="5"/>
</svg>
"""
end

# ---------------------------------------------------------------------------
# 4. WasmMakie.jl — Simple Tactile Mini-Plot Card (4 Primitives)
# ---------------------------------------------------------------------------

function svg_wasmmakie()
    return """
<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 100 100" width="100" height="100" role="img" aria-label="WasmMakie.jl">
  <rect x="13" y="15" width="74" height="70" rx="14" fill="#FBF8F1" stroke="#211C16" stroke-width="5"/>
  <path d="M28 30 L28 70 L72 70" fill="none" stroke="#211C16" stroke-width="5" stroke-linecap="round" stroke-linejoin="round"/>
  <path d="M30 62 C41 61, 43 37, 54 37 C63 37, 65 50, 72 44" fill="none" stroke="#CB3C33" stroke-width="5.2" stroke-linecap="round"/>
  <circle cx="54" cy="37" r="6.5" fill="#4063D8" stroke="#211C16" stroke-width="3.8"/>
</svg>
"""
end

# ---------------------------------------------------------------------------
# 5. Snapshot.jl — Verbatim Canonical Snapshot favicon.svg (Stacked Frames)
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

  <!-- Organic, asymmetrically drifted Group Therapy rings with varied radii & crisp stroke -->
  <g transform="translate(88, 52) scale(1.76)">
    <circle cx="42.8" cy="54.6" r="29.2" fill="none" stroke="$(g_col)" stroke-width="2.45"/>
    <circle cx="55.6" cy="52.4" r="32.2" fill="none" stroke="$(b_col)" stroke-width="2.45"/>
    <circle cx="52.4" cy="43.2" r="30.0" fill="none" stroke="$(p_col)" stroke-width="2.45"/>
    <circle cx="46.4" cy="47.0" r="31.0" fill="none" stroke="$(r_col)" stroke-width="2.45"/>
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
