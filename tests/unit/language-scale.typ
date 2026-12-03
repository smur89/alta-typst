// A language's `scale` rates it, standalone and in the template
// (`adapter.fluency-rating` is the one reading): CEFR, JLPT, HSK and
// ILR levels onto `max-rating`, to the half, ignoring case and
// surrounding spaces. The deprecated `custom.altacv.rating` (#239)
// still wins over it until it's removed; an
// unknown framework or level falls through to `fluency`.

#import "/lib.typ": adapter, alta, altacv

// A language rated from its scale, plus any other fields given.
#let r(fw, lv, max: 6, ..fields) = adapter.fluency-rating(
  (language: "X", scale: (framework: fw, level: lv)) + fields.named(),
  max: max,
)
#assert.eq(r("CEFR", "C2"), 6)
#assert.eq(r(" cefr ", "b2"), 4)
#assert.eq(r("CEFR", "A1"), 1)
#assert.eq(r("CEFR", "B2", max: 5), 3.5)
#assert.eq(r("JLPT", "N1"), 6)
#assert.eq(r("JLPT", "N5", max: 5), 1)
#assert.eq(r("HSK", "3"), 3)
#assert.eq(r("ILR", "0"), 0)
#assert.eq(r("ILR", "5", max: 5), 5)
#assert.eq(r("ILR", "2+", max: 5), 2.5)
#assert.eq(r("ACTFL", "Superior"), none)
#assert.eq(r("ACTFL", "x", max: 5, fluency: "Native"), 5)
#assert.eq(r("CEFR", "A1", max: 5, custom: (altacv: (rating: 4))), 4)
#assert.eq(adapter.fluency-rating((language: "X", scale: "C1"), max: 5), none)

// Both render paths draw a scale-rated language.
#let cv = (
  languages: ((language: "French", scale: (framework: "CEFR", level: "C1")),),
)
#alta(cv)
#show: altacv
#alta(cv)
