// Unit checks for `_skill-rating` and `_term-rating` (data/cv.typ),
// with skill level terms. A language's fluency is
// `adapter.fluency-rating`'s, in adapter.typ.

#import "/internal/data/cv.typ": _skill-levels, _skill-rating, _term-rating

// A skill group's rating as the section reads it, with the default
// `auto` display.
#let rating(group, max) = _skill-rating(group, (
  skill-level-display: auto,
  max-rating: max,
))

// rating: `custom.altacv.rating` wins, known levels scale to
// `max` (case-insensitive, trimmed) and round to the half, and an
// unknown or missing level is `none`.
#assert.eq(rating((level: "Master"), 5), 5.0)
#assert.eq(rating((level: " intermediate "), 5), 3.0)
#assert.eq(rating((level: "Advanced"), 6), 5.0)
#assert.eq(rating((level: "Novice"), 4), 1.0)
#assert.eq(
  rating((level: "Master", custom: (altacv: (rating: 2.5))), 5),
  2.5,
)
#assert.eq(rating((level: "Comfortable"), 5), none)
#assert.eq(rating((:), 5), none)

// _term-rating: the term alone; anything but a string is `none`.
#assert.eq(_term-rating("Expert", _skill-levels, 5), 5.0)
#assert.eq(_term-rating([Expert], _skill-levels, 5), none)
#assert.eq(_term-rating(none, _skill-levels, 5), none)
