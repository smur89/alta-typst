// Single-column layouts, two ways: `column-ratio: 1`, which streams
// each row's left and right sections full width (left-then-right
// order), and a `layout` of full-width rows. See the README's "Layout"
// section.

#import "../lib.typ": alta

#let cv = (
  basics: (
    name: "Jane Doe",
    label: "Senior Engineer",
    email: "jane@example.com",
    phone: "+353 1 555 0100",
    location: "Dublin",
    // Drop the photo so the header is fully text-only.
    image: none,
  ),
  work: (
    (
      name: "Acme Corp",
      position: "Senior Engineer",
      startDate: "Jan 2022",
      highlights: ([Led the migration of the platform.],),
    ),
  ),
  skills: (
    (name: "Languages", keywords: ("Scala", "Haskell")),
  ),
  languages: (
    (language: "English", fluency: "Native"),
  ),
  education: (
    (institution: "Example University", studyType: "M.Sc."),
  ),
)

// First page: `column-ratio: 1` — every section from the default row
// streams in left-then-right order.
#alta(cv, preferences: (column-ratio: 1))

#pagebreak()

// Second page: full-width rows, in their own order.
#alta(cv, preferences: (
  layout: ("work", "education", "skills", "languages"),
))

#pagebreak()

// Third page: partial `column-ratio` with a split row of no right side.
// Exercises the "collapse the grid to avoid a zero-width right cell"
// branch — the left column is rendered full-width even though the ratio
// is less than 1, because there is no right content to allocate space
// for.
#alta(cv, preferences: (
  column-ratio: 0.6,
  layout: ((left: ("work", "volunteer", "projects", "publications")),),
))
