// A CV's `meta.translations` (the same CV in other languages) show as
// one contact-bar entry, each language's tag in capitals linked to its
// URL, standalone and in the template; an entry missing either is
// skipped, and `link-contact-info: (translations: false)` unlinks them.

#import "/lib.typ": adapter, alta, altacv

#let meta = (
  translations: (
    (language: "ga", url: "https://example.com/cv-ga.pdf"),
    (language: " fr ", url: "https://example.com/cv-fr.pdf"),
    (language: "de"),
    (url: "https://example.com/cv.pdf"),
  ),
)
#assert.eq(
  adapter.translations((meta: meta)),
  (
    (language: "GA", url: "https://example.com/cv-ga.pdf"),
    (language: "FR", url: "https://example.com/cv-fr.pdf"),
  ),
)
#assert.eq(adapter.translations((:)), ())

#let cv = (basics: (name: "Jo"), meta: meta)
#alta(cv)
#show: altacv
#alta(cv)
#alta(cv, preferences: (link-contact-info: (translations: false)))
#context assert.eq(
  query(link)
    .filter(l => type(l.dest) == str and l.dest.ends-with(".pdf"))
    .map(l => l.dest),
  ("https://example.com/cv-ga.pdf", "https://example.com/cv-fr.pdf") * 2,
  message: "linked in the first two renders, not the third",
)
// Their URLs ride the PDF's keywords, as `meta.canonical` does.
#context assert(
  query(<alta-internal-document>)
    .first()
    .value
    .keywords
    .contains(
      "https://example.com/cv-ga.pdf",
    ),
)
