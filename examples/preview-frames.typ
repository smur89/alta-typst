// Source for `examples/preview.webp` — the animated README hero.
// One frame per built-in theme, each layering a small override on
// top of the shared `base` preferences below so the animation reads as
// "the template with one or two knobs turned" rather than
// independent configurations.
//
// Frame 1 is the baseline minus the photo. The later frames each
// re-arrange the section columns (moving work to the right,
// pulling volunteer or interests in, dropping one section in
// favour of another) on top of their accent / image / date /
// label variations. The body layout shifts visibly frame-to-frame
// so the animation reads as more than just a colour cycle.
//
// Image presence alternates frame-to-frame: odd frames render
// without a photo (realistic for ATS / anti-bias CVs), even
// frames render with one in a different position, shape or size
// (centred above, left, right; circle, rounded, square). The alternation reinforces that the photo is
// optional — one more knob among many, not the visual anchor.
//
// The theme also changes every frame, one built-in theme each: the
// `altacv` theme (dark red headings over a gold rule) leads, and the
// bolder themes (odd frames) alternate with the single-hue ones (even
// frames), so neighbouring frames differ in character, not just hue.
//
// `photo-position: bottom` is deliberately excluded — the photo
// reads as an afterthought when stacked below the contact bar.

#import "@preview/fontawesome:0.6.2": fa-icon
#import "../lib.typ": alta, altacv, cv-footer, maps-providers, tag, themes
#import "_cv.typ": cv, in-irish, no-image

// Frames 4, 8 and 12 render in Irish (`in-irish`).

// An employer's logo for the frames with `header-images`.
#let logo = image("logo.svg", alt: "Acme Corp")

// Baseline preferences the per-frame overrides patch on top of. A
// richer-than-defaults setup (ISO short-date, OSM maps, CEFR-style
// 6-dot rating) gives the animation more visual surface to vary —
// frames flip themes, swap columns, invert layouts on top of this same
// starting point. Every frame is themed by the template, with a page
// footer and one body size (the loop at the end), so what changes
// between frames is the theme and layout, not the type.
#let base = (
  date-format: "[day padding:none] [month repr:short] [year]",
  maps-provider: maps-providers.osm,
  max-rating: 6,
  layout: (
    (
      left: (
        "work",
        "volunteer",
        "projects",
        "publications",
        "interests",
      ),
      right: (
        "focus-areas",
        "skills",
        "languages",
        "education",
        "certificates",
        "awards",
      ),
    ),
  ),
)

// Show rules over a frame, as a user's restyling: stars in place of
// the rating dots (FontAwesome, in each dot's colour), and entries'
// keywords as tags, spaced as skill rows are.
#let restyled(body) = {
  let star(name, solid: true) = fa-icon(name, solid: solid, size: 0.85em)
  show <alta-rating-full>: star("star")
  show <alta-rating-half>: star("star-half-stroke")
  show <alta-rating-empty>: star("star", solid: false)
  show <alta-keyword>: tag
  show <alta-keywords>: set par(leading: 0.8em, spacing: 0.8em)
  body
}

// Each frame is `(cv: …, theme: …, prefs: …)`, with `wrap` (rules
// around its template: `restyled`) where it sets one. Frames using
// `no-image(cv)` drop the photo; frames using `cv`, or
// `in-irish(cv)` (the content in Irish), keep it. Dict
// spread (`base + (key: value)`) is Typst's equivalent of Scala's
// `base.copy(key = value)`, so each frame reads as a small patch over
// the baseline.
#let frames = (
  // ── Frame 1 ─ altacv + no image ─────────────────────────────────
  // Baseline arrangement: work-heavy left, support sections on the
  // right. The realistic baseline most users ship — photo
  // omitted (ATS- / anti-bias-friendly), the altacv theme.
  (
    cv: no-image(cv),
    theme: themes.altacv,
    prefs: base
      + (
        layout: (
          (
            left: (
              "work",
              "volunteer",
              "projects",
              "publications",
              "awards",
            ),
            right: (
              "focus-areas",
              "skills",
              "languages",
              "education",
              "certificates",
              "interests",
            ),
          ),
        ),
      ),
  ),

  // ── Frame 2 ─ charcoal + photo centred above + side panel left
  // The photo stacked above a centred header, over a narrow side
  // panel on the left (`column-ratio: 0.35`) led by skills and
  // languages, with work leading the main column on the right.
  // Charcoal contrasts the dark red opener.
  (
    cv: cv,
    theme: themes.charcoal,
    prefs: base
      + (
        column-ratio: 0.35,
        photo-position: top,
        header-text-align: center,
        layout: (
          (
            left: (
              "skills",
              "languages",
              "focus-areas",
              "education",
              "certificates",
              "interests",
            ),
            right: (
              "work",
              "volunteer",
              "projects",
              "publications",
            ),
          ),
        ),
      ),
  ),

  // ── Frame 3 ─ rust + no image + single column ───────────────────
  // Single-column layout (every `layout` row full width) led by skills and
  // languages, then work, projects and education, with
  // closure-formatted quarterly date labels ("Q3 2024").
  (
    cv: no-image(cv),
    theme: themes.rust,
    prefs: base
      + (
        date-format: parts => {
          if parts.month == none { return str(parts.year) }
          let quarter = int((parts.month - 1) / 3) + 1
          "Q" + str(quarter) + " " + str(parts.year)
        },
        layout: ("skills", "languages", "work", "projects", "education"),
      ),
  ),

  // ── Frame 4 ─ crimson + photo left + logo and QR right + Irish ──
  // Image swung to the left of the header, an employer's logo and a QR
  // matrix on the right (`header-images`). Section columns swap
  // emphasis (compact / support blocks lead, work and volunteer move
  // right). In Irish (`in-irish`).
  (
    cv: in-irish(cv),
    theme: themes.crimson,
    prefs: base
      + (
        header-images: (left: (auto,), right: (logo,)),
        qr-code: auto,
        layout: (
          (
            left: (
              "focus-areas",
              "skills",
              "languages",
              "education",
              "certificates",
              "awards",
              "interests",
            ),
            right: ("work", "volunteer"),
          ),
        ),
      ),
  ),

  // ── Frame 5 ─ bauhaus + no image + centred + equal columns
  //    + full-width middle
  // A centred header over two columns of equal width
  // (`column-ratio: 0.5`), broken by a `layout` row: projects across
  // the full width between the two split stretches.
  (
    cv: no-image(cv),
    theme: themes.bauhaus,
    prefs: base
      + (
        header-text-align: center,
        column-ratio: 0.5,
        layout: (
          (
            left: ("work", "volunteer"),
            right: (
              "focus-areas",
              "skills",
              "languages",
              "certificates",
              "interests",
            ),
          ),
          "projects",
          (left: ("education",), right: ("publications",)),
        ),
      ),
  ),

  // ── Frame 6 ─ plum + photo right + QR left + short dates + education first
  // Image on the right (canonical default) and a QR matrix on the
  // opposite side — a [QR | text | photo] header showcasing the
  // print-affordance feature on the standard layout. Compact European-
  // style `[day]/[month]/[year]` dates. Education
  // and certificates lead the main column (`column-ratio: 0.6`), ahead
  // of work.
  (
    cv: cv,
    theme: themes.plum,
    prefs: base
      + (
        column-ratio: 0.6,
        qr-code: auto,
        date-format: "[day]/[month]/[year]",
        layout: (
          (
            left: (
              "education",
              "certificates",
              "work",
              "volunteer",
              "awards",
            ),
            right: (
              "focus-areas",
              "skills",
              "languages",
              "projects",
              "publications",
              "interests",
            ),
          ),
        ),
      ),
  ),

  // ── Frame 7 ─ riso + no image + side panel left + projects first
  // A side panel on the left (`column-ratio: 0.42`) of compact
  // sections; projects and publications lead the main column on the
  // right, ahead of work. Name cased naturally.
  (
    cv: no-image(cv),
    theme: themes.riso,
    prefs: base
      + (
        column-ratio: 0.42,
        uppercase-name: false,
        layout: (
          (
            left: (
              "focus-areas",
              "skills",
              "languages",
              "education",
              "certificates",
              "awards",
              "interests",
            ),
            right: (
              "projects",
              "publications",
              "work",
              "volunteer",
            ),
          ),
        ),
      ),
  ),

  // ── Frame 8 ─ teal + rounded photo left + single column + justified + Irish
  // A second single column, this one by `column-ratio: 1`, under a
  // rounded photo on the left, led by education, with body text
  // justified to both edges.
  // In Irish (`in-irish`).
  (
    cv: in-irish(cv),
    theme: themes.teal,
    prefs: base
      + (
        photo-position: left,
        photo-shape: "rounded",
        column-ratio: 1,
        layout: (
          (
            left: ("education", "work", "projects"),
            right: ("skills", "languages"),
          ),
        ),
      ),
    wrap: body => {
      set par(justify: true)
      body
    },
  ),

  // ── Frame 9 ─ catppuccin + logo + right-aligned + narrow panel left
  // Header text aligned right, a logo in place of the photo on its left
  // (`header-images`), over a very narrow side panel on the left
  // (`column-ratio: 0.3`) and a wide main column on the right.
  (
    cv: no-image(cv),
    theme: themes.catppuccin,
    prefs: base
      + (
        column-ratio: 0.3,
        header-text-align: right,
        header-images: (left: (logo,)),
        layout: (
          (
            left: (
              "focus-areas",
              "skills",
              "languages",
              "certificates",
              "interests",
            ),
            right: (
              "work",
              "volunteer",
              "projects",
              "education",
              "awards",
            ),
          ),
        ),
      ),
  ),

  // ── Frame 10 ─ forest + square photo right + wide main column
  //    + full-width end + restyled
  // A square-cropped photo, a wider main column (`column-ratio: 0.7`)
  // for work, volunteer, projects and awards, publications across the
  // full width at the end, and show rules (`restyled`) drawing stars
  // for the rating dots and entries' keywords as tags, with the
  // keyword separator dropped.
  (
    cv: cv,
    theme: themes.forest + (separator: (keywords: "")),
    prefs: base
      + (
        photo-shape: "square",
        column-ratio: 0.7,
        layout: (
          (
            left: (
              "work",
              "volunteer",
              "projects",
              "awards",
            ),
            right: (
              "focus-areas",
              "skills",
              "languages",
              "education",
              "certificates",
              "interests",
            ),
          ),
          "publications",
        ),
      ),
    wrap: restyled,
  ),

  // ── Frame 11 ─ phosphor + no image + publications first + ISO dates
  // ISO 8601 dates (`2024-03`) suiting the terminal look; publications
  // and projects lead the main column on the right
  // (`column-ratio: 0.45`).
  (
    cv: no-image(cv),
    theme: themes.phosphor,
    prefs: base
      + (
        column-ratio: 0.45,
        date-format: "[year]-[month]",
        layout: (
          (
            left: (
              "focus-areas",
              "skills",
              "languages",
              "education",
              "certificates",
              "awards",
            ),
            right: (
              "publications",
              "projects",
              "work",
              "volunteer",
            ),
          ),
        ),
      ),
  ),

  // ── Frame 12 ─ navy + large photo right + full URLs + Irish ──
  // A larger photo (`photo-size: 8em`) on the right, the contact
  // bar set up for paper (unlinked, profiles printed as URLs,
  // `github.com/…`, in place of usernames), with volunteer leading the main column (`column-ratio: 0.62`).
  // In Irish (`in-irish`).
  (
    cv: in-irish(cv),
    theme: themes.navy,
    prefs: base
      + (
        column-ratio: 0.62,
        photo-size: 8em,
        link-contact-info: false,
        print-full-urls: true,
        layout: (
          (
            left: (
              "volunteer",
              "work",
              "education",
              "awards",
            ),
            right: (
              "focus-areas",
              "skills",
              "languages",
              "projects",
              "publications",
              "certificates",
            ),
          ),
        ),
      ),
  ),
)

// Each frame under the template, as a CV would be: its theme, the body
// size and a footer with the name and page numbers.
#for (i, frame) in frames.enumerate() {
  if i > 0 { pagebreak(weak: true) }
  let (cv: frame-cv, theme, prefs, wrap) = (wrap: it => it) + frame
  wrap[
    #show: altacv.with(theme: theme)
    #set text(size: 10.5pt)
    #set page(footer: cv-footer())
    #alta(frame-cv, preferences: prefs)
  ]
}
