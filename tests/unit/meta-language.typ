// A CV's `meta.language` sets the language it's drawn in (labels,
// dates, hyphenation) while the document's is still Typst's default,
// English with no region, standalone, in the template and through
// `resume()`; any other `set text(lang: ..)` wins. `adapter.language`
// is the one reading.

#import "/lib.typ": adapter, alta, altacv
#import "/adapter/json-resume.typ": resume
#import "_plain.typ": plain

#let lang(tag) = adapter.language((meta: (language: tag)))
#context {
  assert.eq(lang("pt-BR"), (lang: "pt", region: "br"))
  assert.eq(lang(" GA "), (lang: "ga", region: none))
  assert.eq(
    lang("zh-Hant-TW"),
    (lang: "zh", region: "tw"),
    message: "script skipped",
  )
  assert.eq(lang("de-CH"), (lang: "de", region: "ch"))
  assert.eq(lang("de-x-CH"), (lang: "de", region: none), message: "private use")
  assert.eq(
    lang("de-u-co-phonebk"),
    (lang: "de", region: none),
    message: "an extension",
  )
  assert.eq(lang("english"), (:), message: "not a language code")
  assert.eq(adapter.language((:)), (:))
}
#set text(region: "ie")
#context assert.eq(lang("ga"), (:), message: "a region set: not the default")
#set text(region: none)

#let cv = (
  meta: (language: "ga"),
  work: ((name: "Acme", position: "Eng", startDate: "2020-01"),),
)
#alta(cv)
#[
  #set text(lang: "de")
  #alta(cv)
]
#show: altacv
#alta(cv)
#resume(cv)
// The section headings (standalone's at level 2, the template's at 1),
// leaving out the entry title.
#context assert.eq(
  query(heading.where(level: 2).or(heading.where(level: 1)))
    .map(h => plain(h.body))
    .filter(b => b != "Eng"),
  ("Taithí Oibre", "Experience", "Taithí Oibre", "Taithí Oibre"),
)
