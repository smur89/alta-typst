// The `case.section` theme token: one page per case, each a scoped
// `altacv`, its section titles written in mixed case (`labels`) so
// each case shows a change: capitals (the default), lower case, small
// capitals, title case, sentence case, and the labels as written. Then
// a section written in markup, its title carrying bold and an
// apostrophe, and a show rule on `<alta-section-title>` that still
// colours the recased title.

#import "../lib.typ": alta, altacv, entry

#let cv = (
  basics: (name: "Case Study", label: "Section title case"),
  work: ((position: "Engineer", name: "Acme", startDate: "2020-01"),),
  skills: ((name: "Languages", keywords: ("Scala", "Rust")),),
  certificates: ((name: "AWS Solutions Architect", issuer: "AWS"),),
)
#let labels = (
  work: "work EXPERIENCE",
  skills: "Skills & TOOLS",
  certificates: "AWS certifications",
)

#for case in ("upper", "lower", "small-caps", "title", "sentence", "as-is") {
  [
    #show: altacv.with(theme: (case: (section: case)), labels: labels)
    #alta(cv)
  ]
  pagebreak()
}

#[
  #show: altacv.with(theme: (case: (section: "title")))
  #show <alta-section-title>: set text(fill: rgb("#1f618d"))
  = what I've *BUILT*
  #entry(title: "Engineer", org: "Acme")[Built things.]
]
