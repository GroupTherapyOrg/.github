#!/usr/bin/env julia
#
# Reproducible Japanese-gallery brand identity & logo generator for GroupTherapyOrg.
# Inspired by the original Group Therapy avatar: deep matte obsidian / warm alabaster washi,
# vast quiet negative space (ma), whisper-thin gossamer hairline rings in four ultra-muted
# ink tones, and wide-tracked light-weight uppercase typography tucked in the bottom-right.
#
# Usage:
#   julia --project=logos logos/generate_logos.jl

using CairoMakie
using Colors
using GeometryBasics

# ---------------------------------------------------------------------------
# Design System Palette (matches DESIGN_SYSTEM.md)
# ---------------------------------------------------------------------------

struct Palette
    name::Symbol
    bg::RGBAf
    surface::RGBAf
    ink::RGBAf
    ink_secondary::RGBAf
    ink_muted::RGBAf
    border::RGBAf
    rule::RGBAf
    crimson::RGBAf
    pine::RGBAf
    indigo::RGBAf
    plum::RGBAf
end

hex_rgba(s::AbstractString, alpha::Real = 1.0) = RGBAf(parse(RGB, s), Float32(alpha))
with_alpha(c::RGBAf, a::Real) = RGBAf(c.r, c.g, c.b, Float32(a))

const WASHI_LIGHT = Palette(
    :light,
    hex_rgba("#F6F5F1"),            # Warm alabaster / Washi canvas
    hex_rgba("#FFFFFF"),            # Elevated surface
    hex_rgba("#1A1A18"),            # Primary sumi ink
    hex_rgba("#5C5A52"),            # Secondary ink
    hex_rgba("#8A877E"),            # Quiet label ink
    hex_rgba("#1A1A18", 0.10),      # Subtle card hairline
    hex_rgba("#1A1A18", 0.24),      # Delicate typographic underline
    hex_rgba("#A64B4B"),            # Muted crimson
    hex_rgba("#4E8A5E"),            # Muted pine
    hex_rgba("#4D66A8"),            # Muted indigo
    hex_rgba("#7C5C9E"),            # Muted plum
)

const OBSIDIAN_DARK = Palette(
    :dark,
    hex_rgba("#0D0D0D"),            # Deep matte obsidian canvas
    hex_rgba("#151514"),            # Elevated surface
    hex_rgba("#EFECE6"),            # Warm off-white ink
    hex_rgba("#9E9B93"),            # Secondary ink
    hex_rgba("#6E6B64"),            # Quiet label ink
    hex_rgba("#EFECE6", 0.10),      # Subtle card hairline
    hex_rgba("#EFECE6", 0.24),      # Delicate typographic underline
    hex_rgba("#C45B5B"),            # Muted crimson
    hex_rgba("#5EA370"),            # Muted pine
    hex_rgba("#637EC4"),            # Muted indigo
    hex_rgba("#9474B8"),            # Muted plum
)

# Resolve crisp light-weight typography (vectorized to SVG <path> by CairoMakie)
function resolve_font(candidates::Vector{String}, fallback::String = "DejaVu Sans")
    for name in candidates
        try
            ft = Makie.to_font(name)
            if ft !== nothing && lowercase(ft.family_name) != "tex gyre heros makie"
                return name
            end
        catch
        end
    end
    return fallback
end

const FONT_GALLERY = resolve_font(["Avenir Book", "Hiragino Sans W3", "Helvetica Neue", "Inter", "DejaVu Sans"])
const FONT_SUB     = resolve_font(["Helvetica Neue", "Avenir Book", "Inter", "DejaVu Sans"])
const FONT_MONO    = resolve_font(["Menlo", "SF Mono", "DejaVu Sans Mono"])

# ---------------------------------------------------------------------------
# Pure Geometric & Typographic Helpers
# ---------------------------------------------------------------------------

function circle_pts(cx::Real, cy::Real, r::Real; n::Int = 240)
    θs = range(0.0, 2π; length = n + 1)
    return [Point2f(cx + r * cos(θ), cy + r * sin(θ)) for θ in θs]
end

function rounded_rect_pts(x0::Real, y0::Real, x1::Real, y1::Real, r::Real; n_corner::Int = 24)
    r = min(r, (x1 - x0) / 2, (y1 - y0) / 2)
    pts = Point2f[]
    corners = [
        (x1 - r, y1 - r, 0.0,    π / 2),
        (x0 + r, y1 - r, π / 2,  π),
        (x0 + r, y0 + r, π,      3π / 2),
        (x1 - r, y0 + r, 3π / 2, 2π),
    ]
    for (cx, cy, a1, a2) in corners
        for θ in range(a1, a2; length = n_corner)
            push!(pts, Point2f(cx + r * cos(θ), cy + r * sin(θ)))
        end
    end
    return pts
end

function draw_closed_line!(ax, pts::Vector{Point2f}; color, linewidth)
    closed = vcat(pts, [pts[1]])
    lines!(ax, closed; color = color, linewidth = linewidth, linecap = :round, joinstyle = :round)
end

function draw_ring!(ax, cx::Real, cy::Real, r::Real; color::RGBAf, linewidth::Real)
    lines!(ax, circle_pts(cx, cy, r); color = color, linewidth = linewidth, linecap = :round)
end

# Wide-track uppercase string cleanly for gallery typography
function track_caps(s::AbstractString; sep::AbstractString = "  ")
    words = split(uppercase(s), " ")
    return join([join(collect(w), sep) for w in words], "     ")
end

# Matte gallery square card + bottom-right wide-tracked uppercase label & hairline rule
function draw_gallery_card!(ax, pal::Palette, label_lines::Vector{String}; scale::Float64 = 1.0)
    pad = 0.016
    card = rounded_rect_pts(-1.0 + pad, -1.0 + pad, 1.0 - pad, 1.0 - pad, 0.16; n_corner = 24)
    poly!(ax, card; color = pal.bg, strokewidth = 0)
    draw_closed_line!(ax, card; color = pal.border, linewidth = max(0.85, 1.0 * scale))

    # Quiet wide-tracked uppercase typography tucked cleanly in bottom-right
    x_right = 0.77
    fs = 11.2 * scale
    label_color = with_alpha(pal.ink, pal.name == :dark ? 0.74 : 0.76)

    if length(label_lines) == 2
        text!(ax, x_right, -0.535; text = track_caps(label_lines[1]; sep = " "),
              font = FONT_GALLERY, fontsize = fs, color = label_color, align = (:right, :center))
        text!(ax, x_right, -0.665; text = track_caps(label_lines[2]; sep = " "),
              font = FONT_GALLERY, fontsize = fs, color = label_color, align = (:right, :center))
    else
        text!(ax, x_right, -0.655; text = track_caps(label_lines[1]; sep = " "),
              font = FONT_GALLERY, fontsize = fs, color = label_color, align = (:right, :center))
    end

    # Single delicate hairline underline tucked beneath right edge
    lines!(
        ax,
        [Point2f(0.45, -0.765), Point2f(x_right, -0.765)];
        color = pal.rule,
        linewidth = max(0.75, 0.9 * scale),
        linecap = :round,
    )
end

# ---------------------------------------------------------------------------
# 1. GroupTherapy — 4 Gossamer Offset Overlapping Hairline Rings
# ---------------------------------------------------------------------------

function draw_grouptherapy_motif!(ax, pal::Palette; cx::Real = -0.16, cy::Real = 0.19,
                                  r::Real = 0.45, lw::Real = 1.65)
    a = pal.name == :dark ? 0.74 : 0.76
    dx, dy = 0.052 * (r / 0.45), 0.050 * (r / 0.45)

    # Four subtle compass offsets matching the poetic rhythm of the original avatar
    draw_ring!(ax, cx - dx,       cy - 0.85 * dy, r; color = with_alpha(pal.pine,    a), linewidth = lw)
    draw_ring!(ax, cx + 0.85 * dx, cy - dy,       r; color = with_alpha(pal.indigo,  a), linewidth = lw)
    draw_ring!(ax, cx + dx,       cy + 0.85 * dy, r; color = with_alpha(pal.plum,    a), linewidth = lw)
    draw_ring!(ax, cx - 0.75 * dx, cy + dy,       r; color = with_alpha(pal.crimson, a), linewidth = lw)
end

function draw_grouptherapy!(ax, pal::Palette; scale::Float64 = 1.0)
    draw_gallery_card!(ax, pal, ["GROUP", "THERAPY"]; scale = scale)
    draw_grouptherapy_motif!(ax, pal; lw = max(1.15, 1.65 * scale))
end

# ---------------------------------------------------------------------------
# 2. WasmTarget — Concentric Whisper-Thin Rings + 2 Delicate Orthogonal Crosshairs
# ---------------------------------------------------------------------------

function draw_wasmtarget!(ax, pal::Palette; scale::Float64 = 1.0)
    draw_gallery_card!(ax, pal, ["WASM", "TARGET"]; scale = scale)

    cx, cy = -0.16, 0.19
    lw = max(1.10, 1.55 * scale)
    a_hi = pal.name == :dark ? 0.78 : 0.78
    a_lo = pal.name == :dark ? 0.62 : 0.64

    # Four quiet concentric hairline rings (no filled bullseye)
    draw_ring!(ax, cx, cy, 0.47; color = with_alpha(pal.indigo,  a_hi), linewidth = lw)
    draw_ring!(ax, cx, cy, 0.35; color = with_alpha(pal.plum,    a_lo), linewidth = lw)
    draw_ring!(ax, cx, cy, 0.23; color = with_alpha(pal.pine,    a_lo), linewidth = lw)
    draw_ring!(ax, cx, cy, 0.11; color = with_alpha(pal.crimson, a_hi), linewidth = lw)

    # Delicate orthogonal crosshair ticks along horizontal & vertical axes
    tick_color = with_alpha(pal.ink, pal.name == :dark ? 0.42 : 0.40)
    tick_lw = max(0.9, 1.25 * scale)
    for (x1, y1, x2, y2) in (
        (cx - 0.56, cy, cx - 0.39, cy),
        (cx + 0.39, cy, cx + 0.56, cy),
        (cx, cy - 0.56, cx, cy - 0.39),
        (cx, cy + 0.39, cx, cy + 0.56),
    )
        lines!(ax, [Point2f(x1, y1), Point2f(x2, y2)];
               color = tick_color, linewidth = tick_lw, linecap = :round)
    end
end

# ---------------------------------------------------------------------------
# 3. Therapy — Quiet Eccentric Ripple Rings Expanding from an Offset Focus
# ---------------------------------------------------------------------------

function draw_therapy!(ax, pal::Palette; scale::Float64 = 1.0)
    draw_gallery_card!(ax, pal, ["THERAPY"]; scale = scale)

    lw = max(1.10, 1.55 * scale)

    # Nested hairline circles expanding gently along a calm upper-left -> lower-right axis
    ripples = [
        (-0.34, 0.36, 0.14, pal.pine,    0.82),
        (-0.27, 0.30, 0.25, pal.indigo,  0.72),
        (-0.20, 0.24, 0.36, pal.plum,    0.64),
        (-0.13, 0.18, 0.47, pal.crimson, 0.54),
    ]
    for (rx, ry, rad, col, alpha) in ripples
        draw_ring!(ax, rx, ry, rad; color = with_alpha(col, alpha), linewidth = lw)
    end
end

# ---------------------------------------------------------------------------
# 4. WasmMakie — Hairline L-Axes + Muted Spectral Gaussian Curves (No Outer Ring)
# ---------------------------------------------------------------------------

function draw_wasmmakie!(ax, pal::Palette; scale::Float64 = 1.0)
    draw_gallery_card!(ax, pal, ["WASM", "MAKIE"]; scale = scale)

    # Open architectural plot frame positioned in the upper-left quiet space
    x0, x1 = -0.62, 0.34
    y0, y1 = -0.22, 0.64
    w = x1 - x0
    h = y1 - y0

    axis_color = with_alpha(pal.ink, pal.name == :dark ? 0.54 : 0.48)
    tick_color = with_alpha(pal.ink, pal.name == :dark ? 0.44 : 0.40)
    axis_lw = max(1.0, 1.35 * scale)
    tick_lw = max(0.85, 1.15 * scale)
    curve_lw = max(1.10, 1.55 * scale)

    # Delicate L-axes (clean y and x axes)
    lines!(
        ax,
        [Point2f(x0, y1), Point2f(x0, y0), Point2f(x1, y0)];
        color = axis_color,
        linewidth = axis_lw,
        linecap = :round,
        joinstyle = :miter,
    )

    # Subtle outward hairline ticks
    tlen = 0.042
    for frac in (0.28, 0.58, 0.88)
        ty = y0 + frac * h
        lines!(ax, [Point2f(x0 - tlen, ty), Point2f(x0, ty)];
               color = tick_color, linewidth = tick_lw, linecap = :round)
        tx = x0 + frac * w
        lines!(ax, [Point2f(tx, y0 - tlen), Point2f(tx, y0)];
               color = tick_color, linewidth = tick_lw, linecap = :round)
    end

    # Three graceful muted-spectral Gaussian / harmonic curves floating cleanly above the axis
    y_base = y0 + 0.06 * h
    amp_max = 0.78 * h
    curves = [
        # (color, center μ, width σ, relative height, alpha)
        (pal.indigo,  0.40, 0.145, 0.96, pal.name == :dark ? 0.84 : 0.82),
        (pal.crimson, 0.63, 0.160, 0.70, pal.name == :dark ? 0.78 : 0.76),
        (pal.pine,    0.29, 0.185, 0.46, pal.name == :dark ? 0.72 : 0.70),
    ]
    ts = range(0.03, 0.97; length = 220)
    for (col, μ, σ, rel_h, alpha) in curves
        xs = Float32[x0 + t * w for t in ts]
        ys = Float32[y_base + rel_h * amp_max * exp(-0.5 * ((t - μ) / σ)^2) for t in ts]
        lines!(ax, xs, ys; color = with_alpha(col, alpha), linewidth = curve_lw, linecap = :round)
    end
end

# ---------------------------------------------------------------------------
# 5. Snapshot — Stepped Hairline Frame Stack + Aperture Ring (Blended Existing Logo)
# ---------------------------------------------------------------------------

function draw_snapshot!(ax, pal::Palette; scale::Float64 = 1.0)
    draw_gallery_card!(ax, pal, ["SNAPSHOT"]; scale = scale)

    # Blend Snapshot's existing 3-stepped-frame + aperture-dot icon into our gallery hairlines
    cx, cy = -0.16, 0.19
    s = 0.60                  # square frame side length
    half = s / 2
    r_corner = 0.072          # crisp architectural rounded corner
    step = 0.125              # diagonal cascade offset (upper-left -> lower-right)
    lw = max(1.10, 1.55 * scale)

    frames = [
        # Back-to-front stepped frames (opaque card-bg fill preserves clean Snapshot layering)
        (cx - step, cy + step, pal.indigo,  pal.name == :dark ? 0.58 : 0.56, 0.0),
        (cx,        cy,        pal.pine,    pal.name == :dark ? 0.66 : 0.64, 0.0),
        (cx + step, cy - step, pal.plum,    pal.name == :dark ? 0.86 : 0.84, pal.name == :dark ? 0.10 : 0.07),
    ]

    for (fx, fy, col, stroke_alpha, wash_alpha) in frames
        pts = rounded_rect_pts(fx - half, fy - half, fx + half, fy + half, r_corner; n_corner = 18)
        poly!(ax, pts; color = pal.bg, strokewidth = 0)
        if wash_alpha > 0.0
            poly!(ax, pts; color = with_alpha(col, wash_alpha), strokewidth = 0)
        end
        draw_closed_line!(ax, pts; color = with_alpha(col, stroke_alpha), linewidth = lw)
    end

    # Centered gossamer aperture ring inside the front frame (echoing Snapshot's center circle)
    front_x = cx + step
    front_y = cy - step
    draw_ring!(
        ax, front_x, front_y, 0.112;
        color = with_alpha(pal.crimson, pal.name == :dark ? 0.82 : 0.80),
        linewidth = max(1.05, 1.45 * scale),
    )
end

# ---------------------------------------------------------------------------
# Export Helpers
# ---------------------------------------------------------------------------

const MARKS = [
    ("grouptherapy", "GroupTherapyOrg", draw_grouptherapy!),
    ("wasmtarget",   "WasmTarget.jl",   draw_wasmtarget!),
    ("therapy",      "Therapy.jl",      draw_therapy!),
    ("wasmmakie",    "WasmMakie.jl",    draw_wasmmakie!),
    ("snapshot",     "Snapshot.jl",     draw_snapshot!),
]

function render_mark(draw_fn, pal::Palette, out_base::AbstractString; size_pt::Int = 256)
    fig = Figure(size = (size_pt, size_pt), figure_padding = 0, backgroundcolor = :transparent)
    ax = Axis(fig[1, 1]; aspect = DataAspect(), backgroundcolor = :transparent)
    limits!(ax, -1.0, 1.0, -1.0, 1.0)
    hidedecorations!(ax)
    hidespines!(ax)

    draw_fn(ax, pal; scale = size_pt / 256.0)

    save("$(out_base).svg", fig)
    save("$(out_base).png", fig; px_per_unit = 4)
end

# ---------------------------------------------------------------------------
# Hero Organization Banner (1200 x 300 pt — Gallery Poster Minimalism)
# ---------------------------------------------------------------------------

function render_banner(pal::Palette, out_base::AbstractString)
    W, H = 1200, 300
    fig = Figure(size = (W, H), figure_padding = 0, backgroundcolor = :transparent)

    ax = Axis(fig[1, 1]; backgroundcolor = :transparent)
    limits!(ax, 0.0, Float64(W), 0.0, Float64(H))
    hidedecorations!(ax)
    hidespines!(ax)

    # Matte gallery poster surface
    pad = 4.0
    card = rounded_rect_pts(pad, pad, W - pad, H - pad, 16.0; n_corner = 24)
    poly!(ax, card; color = pal.bg, strokewidth = 0)
    draw_closed_line!(ax, card; color = pal.border, linewidth = 1.2)

    # Four gossamer offset rings floating gracefully in the left quiet space
    draw_grouptherapy_motif!(ax, pal; cx = 186.0, cy = 152.0, r = 90.0, lw = 1.75)

    # Vast quiet ma across the center, opening to right-aligned gallery typography
    x_right = 1114.0
    text!(
        ax, x_right, 174.0;
        text = track_caps("GROUP THERAPY"; sep = "  "),
        font = FONT_GALLERY,
        fontsize = 30.0,
        color = with_alpha(pal.ink, pal.name == :dark ? 0.90 : 0.88),
        align = (:right, :center),
    )

    # Single delicate hairline rule aligned flush with the title measure
    lines!(
        ax,
        [Point2f(672.0, 138.0), Point2f(x_right, 138.0)];
        color = pal.rule,
        linewidth = 1.0,
        linecap = :round,
    )

    # Plain-English subtitle tucked cleanly underneath
    text!(
        ax, x_right, 108.0;
        text = "JULIA TO WEBASSEMBLY   ·   FULL-STACK WEB APPS   ·   PLUTO TOOLS",
        font = FONT_SUB,
        fontsize = 11.8,
        color = pal.ink_secondary,
        align = (:right, :center),
    )

    save("$(out_base).svg", fig)
    save("$(out_base).png", fig; px_per_unit = 4)
end

# ---------------------------------------------------------------------------
# Visual QA Contact Sheet (All 5 Marks on Light Washi & Dark Obsidian)
# ---------------------------------------------------------------------------

function render_contact_sheet(out_path::AbstractString)
    W, H = 1360, 780
    light_mat = hex_rgba("#EAE8E1")
    dark_mat  = hex_rgba("#050505")

    fig = Figure(size = (W, H), figure_padding = 0, backgroundcolor = light_mat)
    ax = Axis(fig[1, 1]; backgroundcolor = light_mat)
    limits!(ax, 0.0, Float64(W), 0.0, Float64(H))
    hidedecorations!(ax)
    hidespines!(ax)

    # Top half: Light Washi matting (y: 356..780), Bottom half: Dark Obsidian matting (y: 0..356)
    poly!(ax, [Point2f(0, 0), Point2f(W, 0), Point2f(W, 356), Point2f(0, 356)];
          color = dark_mat, strokewidth = 0)
    lines!(ax, [Point2f(0, 356), Point2f(W, 356)]; color = hex_rgba("#1A1A18", 0.14), linewidth = 1.0)

    # Quiet exhibition header
    text!(ax, 54.0, 728.0; text = track_caps("GROUP THERAPY"; sep = " "),
          font = FONT_GALLERY, fontsize = 17.0, color = WASHI_LIGHT.ink, align = (:left, :center))
    lines!(ax, [Point2f(284.0, 716.0), Point2f(284.0, 740.0)];
           color = WASHI_LIGHT.rule, linewidth = 1.0, linecap = :round)
    text!(ax, 306.0, 728.0; text = "Gallery Mark System  ·  Pure Julia + CairoMakie",
          font = FONT_SUB, fontsize = 13.5, color = WASHI_LIGHT.ink_secondary, align = (:left, :center))

    # Muted ink legend (top-right, whisper-thin open rings instead of chunky filled dots!)
    swatches = [
        ("Crimson", WASHI_LIGHT.crimson),
        ("Pine",    WASHI_LIGHT.pine),
        ("Indigo",  WASHI_LIGHT.indigo),
        ("Plum",    WASHI_LIGHT.plum),
    ]
    for (i, (lbl, col)) in enumerate(swatches)
        sx = W - 436.0 + (i - 1) * 102.0
        draw_ring!(ax, sx, 728.0, 6.5; color = with_alpha(col, 0.85), linewidth = 1.5)
        text!(ax, sx + 14.0, 728.0; text = lbl, font = FONT_SUB, fontsize = 12.5,
              color = WASHI_LIGHT.ink_secondary, align = (:left, :center))
    end

    # Section kickers
    text!(ax, 54.0, 668.0; text = "LIGHT  ·  ALABASTER WASHI (#F6F5F1)",
          font = FONT_MONO, fontsize = 10.5, color = WASHI_LIGHT.ink_muted, align = (:left, :center))
    text!(ax, 54.0, 318.0; text = "DARK  ·  MATTE OBSIDIAN (#0D0D0D)",
          font = FONT_MONO, fontsize = 10.5, color = OBSIDIAN_DARK.ink_muted, align = (:left, :center))

    # 5 gallery square tiles in each row
    margin_x = 54.0
    gap = 28.0
    n_marks = length(MARKS)
    tile = (W - 2 * margin_x - (n_marks - 1) * gap) / n_marks  # ~228pt square!

    for (row_pal, tile_y, label_y) in (
        (WASHI_LIGHT,   414.0, 390.0),
        (OBSIDIAN_DARK,  64.0,  40.0),
    )
        for (i, (slug, label, draw_fn)) in enumerate(MARKS)
            x0 = margin_x + (i - 1) * (tile + gap)
            cx = x0 + tile / 2

            ax_tile = Axis(
                fig;
                bbox = BBox(x0, x0 + tile, tile_y, tile_y + tile),
                aspect = DataAspect(),
                backgroundcolor = :transparent,
            )
            limits!(ax_tile, -1.0, 1.0, -1.0, 1.0)
            hidedecorations!(ax_tile)
            hidespines!(ax_tile)
            draw_fn(ax_tile, row_pal; scale = tile / 256.0)

            text!(ax, cx, label_y; text = "$(label)  ·  $(slug)",
                  font = FONT_MONO, fontsize = 10.5,
                  color = row_pal.ink_muted, align = (:center, :center))
        end
    end

    save(out_path, fig; px_per_unit = 2)
end

# ---------------------------------------------------------------------------
# Main Entrypoint
# ---------------------------------------------------------------------------

function main(args::Vector{String} = ARGS)
    banners_only = "--banners-only" in args
    repo_root = normpath(joinpath(@__DIR__, ".."))
    out_dir = joinpath(repo_root, "assets", "logos")
    mkpath(out_dir)

    println("Generating GroupTherapyOrg brand assets in: ", out_dir)
    println("  Fonts -> gallery: $(FONT_GALLERY) | sub: $(FONT_SUB) | mono: $(FONT_MONO)")

    if !banners_only
        for (slug, _, draw_fn) in MARKS
            for pal in (WASHI_LIGHT, OBSIDIAN_DARK)
                base = joinpath(out_dir, "$(slug)-$(pal.name)")
                render_mark(draw_fn, pal, base)
                println("  ✓ $(slug)-$(pal.name).{svg,png}")
            end
        end
    end

    for pal in (WASHI_LIGHT, OBSIDIAN_DARK)
        base = joinpath(out_dir, "grouptherapy-banner-$(pal.name)")
        render_banner(pal, base)
        println("  ✓ grouptherapy-banner-$(pal.name).{svg,png}")
    end

    if !banners_only
        contact_path = joinpath(out_dir, "contact-sheet.png")
        render_contact_sheet(contact_path)
        println("  ✓ contact-sheet.png")
    end
    println("Done.")
end

if abspath(PROGRAM_FILE) == @__FILE__
    main()
end
