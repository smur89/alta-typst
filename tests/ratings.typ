// Ratings as dots: language ratings, LinkedIn fluency strings and
// skill levels, on the default 5-dot scale and on others
// (`preferences.max-rating`). Documents:
//
//   1. Language ratings from `scale`: whole dots (CEFR), half dots and
//      none (ILR's plus levels and 0), the full scale, and the
//      fluency-string fallback.
//   2. A 6-dot scale: CEFR's six levels fill it a level a dot, and an
//      ILR plus level rounds to a half dot above the default cap.
//   3–5. LinkedIn `fluency` strings scale to `max-rating`, rounded to
//      the nearest half, so they fit any dot count instead of
//      overflowing a smaller scale, as a `scale` does. Fluency matches
//      case-insensitively (Portuguese: lowercase, padded). The default
//      5-dot scale, then 4 and 6 dots.
//   6. `skills[].level`: a known level turns into dots on the
//      `max-rating` scale (`Master` fills them, `Intermediate` 3 of 5),
//      `custom.altacv.rating` overrides it, an unknown level shows as
//      text, and a group with neither keeps today's look.
//   7. The same, forced to text (`skill-level-display: "text"`).

#import "../lib.typ": alta

#alta((
  basics: (name: "Jane Doe", email: "jane@example.com"),
  languages: (
    (language: "English", scale: (framework: "CEFR", level: "C2")),
    (language: "French", scale: (framework: "ILR", level: "4+")),
    (language: "Spanish", scale: (framework: "ILR", level: "2+")),
    (language: "Portuguese", scale: (framework: "ILR", level: "0")),
    (language: "German", fluency: "Elementary"),
    (language: "Italian", fluency: "Native"),
  ),
))

#pagebreak()

// A 6-dot scale, rated from each language's scale.
#alta(
  (
    basics: (name: "Jean Dupont", email: "jean@example.com"),
    languages: (
      (language: "French", scale: (framework: "CEFR", level: "C2")),
      (language: "English", scale: (framework: "ILR", level: "4+")),
      (language: "German", scale: (framework: "CEFR", level: "B2")),
      (language: "Spanish", scale: (framework: "CEFR", level: "A2")),
    ),
  ),
  preferences: (max-rating: 6),
)

#pagebreak()

#let fluency-cv(name) = (
  basics: (name: name, email: "jane@example.com"),
  languages: (
    (language: "English", fluency: "Native"),
    (language: "German", fluency: "Full Professional"),
    (language: "Irish", fluency: "Professional Working"),
    (language: "French", fluency: "Limited Working"),
    (language: "Italian", fluency: "Elementary"),
    (language: "Spanish", scale: (framework: "ILR", level: "2")),
    (language: "Portuguese", fluency: " professional working "),
  ),
)

#alta(fluency-cv("Five Dots"))

#pagebreak()

#alta(fluency-cv("Four Dots"), preferences: (max-rating: 4))

#pagebreak()

#alta(fluency-cv("Six Dots"), preferences: (max-rating: 6))

#pagebreak()

#let skills-cv = (
  basics: (name: "Jane Doe"),
  skills: (
    (name: "Backend", level: "Master", keywords: ("Scala", "Kafka")),
    (name: "Infra", level: "Intermediate", keywords: ("AWS", "Terraform")),
    (
      name: "Frontend",
      level: "Beginner",
      custom: (altacv: (rating: 2.5)),
      keywords: ("React",),
    ),
    (name: "Data", level: "Comfortable", keywords: ("SQL", "dbt")),
    (name: "Tooling", keywords: ("Nix", "Bazel")),
  ),
)

#alta(skills-cv)

#pagebreak()

#alta(skills-cv, preferences: (skill-level-display: "text"))
