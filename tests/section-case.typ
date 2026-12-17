// The `case.section` theme token: one page per case, each a scoped
// `altacv`, its tagline naming the case, its section titles written in
// mixed case (`labels`) so each case shows a change, and a name and an
// acronym (`GitHub`, `AWS`) so it shows which keep their capitals:
// capitals (the default), lower case, small capitals, title case,
// sentence case, and the labels as written. Typst's
// `smallcaps` uses the font's own small-caps glyphs, which Lato lacks,
// so that page is set in Libertinus Serif (bundled with Typst), which
// has them. Then a section written in markup, its title carrying bold
// and an apostrophe, and a show rule on `<alta-section-title>` that
// still colours the recased title.

#import "../lib.typ": alta, altacv, entry, sentence-case, title-case

#let cv = (
  basics: (name: "Case Study", label: "Section title casing"),
  work: ((position: "Engineer", name: "Acme", startDate: "2020-01"),),
  skills: ((name: "Languages", keywords: ("Scala", "Rust")),),
  certificates: ((name: "AWS Solutions Architect", issuer: "AWS"),),
)
#let labels = (
  work: "work EXPERIENCE",
  skills: "Skills & TOOLS",
  certificates: "AWS certifications and projects on GitHub",
)
// `cv`, its tagline followed by the case's name.
#let cv-with-casing-mode-text(cv, mode) = {
  cv.basics.label += " → " + mode
  cv
}
#let casing-tests = (
  ("upper", (case: (section: upper))),
  ("lower", (case: (section: lower))),
  ("smallcaps", (case: (section: smallcaps), font: "Libertinus Serif")),
  ("title-case", (case: (section: title-case))),
  ("sentence-case", (case: (section: sentence-case))),
  ("as-written", (case: (section: it => it))),
)

#for (mode-name, theme) in casing-tests {
  [
    #show: altacv.with(theme: theme, labels: labels)
    #alta(cv-with-casing-mode-text(cv, mode-name))
  ]
  pagebreak()
}

#[
  #show: altacv.with(theme: (case: (section: title-case)))
  #show <alta-section-title>: set text(fill: rgb("#1f618d"))
  = what I've *BUILT*
  #entry(title: "Engineer", org: "Acme")[Built things.]
]
