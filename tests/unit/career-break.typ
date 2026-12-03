// A career break is titled with `labels.career-break`, standalone and
// in the template, in the document's language; other entries keep
// their position.

#import "/lib.typ": alta, altacv
#import "_plain.typ": plain

#let cv = (
  work: (
    (name: "Acme", position: "Engineer", startDate: "2021"),
    (type: "Career-Break", startDate: "2020", summary: [Parental leave.]),
  ),
)

#alta(cv)
#set text(lang: "ga")
#alta(cv)
#set text(lang: "en")
#show: altacv
#alta(cv)
#context assert.eq(
  query(<alta-internal-entry>).map(h => plain(h.body)),
  (
    "Engineer",
    "Career break",
    "Engineer",
    "Sos gairme",
    "Engineer",
    "Career break",
  ),
)
