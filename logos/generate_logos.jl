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
# 4. WasmMakie — Gossamer Phase-Shifted Harmonic Waves Inside a Hairline Ring
# ---------------------------------------------------------------------------

function draw_wasmmakie!(ax, pal::Palette; scale::Float64 = 1.0)
    draw_gallery_card!(ax, pal, ["WASM", "MAKIE"]; scale = scale)

    cx, cy = -0.16, 0.19
    R = 0.47
    lw = max(1.10, 1.55 * scale)

    # Single quiet circular framing ring
    draw_ring!(ax, cx, cy, R;
               color = with_alpha(pal.ink, pal.name == :dark ? 0.38 : 0.36),
               linewidth = max(0.95, 1.35 * scale))

    # Four gossamer phase-shifted harmonic hairline waves tapered smoothly via Hann window
    waves = [
        (pal.indigo,  0.00, 0.25, 1.15, 0.78),
        (pal.pine,    0.65, 0.22, 1.05, 0.72),
        (pal.plum,    1.35, 0.19, 0.95, 0.66),
        (pal.crimson, 2.10, 0.16, 1.25, 0.62),
    ]
    n = 260
    r_inner = R - 0.03
    ts = range(-1.0, 1.0; length = n)
    for (col, phase, amp, freq, alpha) in waves
        xs = Float32[]
        ys = Float32[]
        for t in ts
            dx = t * r_inner
            # Smooth Hann window (zero slope at endpoints) so waves float cleanly inside the ring
            env = cos(0.5 * π * t)^2
            dy = amp * env * sin(π * freq * t + phase)
            if dx^2 + dy^2 <= (R - 0.015)^2
                push!(xs, Float32(cx + dx))
                push!(ys, Float32(cy + dy))
            end
        end
        lines!(ax, xs, ys; color = with_alpha(col, alpha), linewidth = lw, linecap = :round)
    end
end

# ---------------------------------------------------------------------------
# 5. Snapshot — Whisper-Thin Aperture Ring Framed by 4 Delicate Corner Crop Marks
# ---------------------------------------------------------------------------

function draw_snapshot!(ax, pal::Palette; scale::Float64 = 1.0)
    draw_gallery_card!(ax, pal, ["SNAPSHOT"]; scale = scale)

    cx, cy = -0.16, 0.19
    lw = max(1.10, 1.55 * scale)

    # Delicate gallery corner crop marks (open viewfinder aperture)
    b = 0.50
    arm = 0.14
    crop_color = with_alpha(pal.ink, pal.name == :dark ? 0.52 : 0.48)
    crop_lw = max(0.95, 1.35 * scale)
    corners = [
        [Point2f(cx - b, cy + b - arm), Point2f(cx - b, cy + b), Point2f(cx - b + arm, cy + b)],
        [Point2f(cx + b - arm, cy + b), Point2f(cx + b, cy + b), Point2f(cx + b, cy + b - arm)],
        [Point2f(cx + b, cy - b + arm), Point2f(cx + b, cy - b), Point2f(cx + b - arm, cy - b)],
        [Point2f(cx - b + arm, cy - b), Point2f(cx - b, cy - b), Point2f(cx - b, cy - b + arm)],
    ]
    for cpts in corners
        lines!(ax, cpts; color = crop_color, linewidth = crop_lw, linecap = :round, joinstyle = :round)
    end

    # Gossamer aperture rings suspended calmly inside the crop frame
    a_hi = pal.name == :dark ? 0.76 : 0.78
    a_lo = pal.name == :dark ? 0.62 : 0.64
    draw_ring!(ax, cx,          cy,          0.39; color = with_alpha(pal.plum,    a_hi), linewidth = lw)
    draw_ring!(ax, cx + 0.018,  cy - 0.015,  0.34; color = with_alpha(pal.indigo,  a_lo), linewidth = lw)
    draw_ring!(ax, cx - 0.014,  cy + 0.015,  0.27; color = with_alpha(pal.crimson, a_lo * 0.92), linewidth = max(1.0, 1.35 * scale))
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

    # Quiet factual subtitle tucked cleanly underneath
    text!(
        ax, x_right, 108.0;
        text = "JULIA TO WASMGC   ·   ISLANDS   ·   NOTEBOOK TOOLING",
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
