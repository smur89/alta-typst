// A work entry's `type` follows its organisation, standalone and in
// the template; a career break and an untyped entry add nothing.

#import "/lib.typ": alta, altacv

#let role = (name: "Acme", position: "Engineer")
#let cv = (
  work: (
    role + (type: "part-time contract"),
    role + (type: "Locum"),
    role + (type: "career-break"),
    role,
  ),
)
// Each facts line's text, gathered as it's laid out: it's built in
// `context`, so a query sees no text, and the organisation is a run
// of its own, so a string show rule can't match across it.
#let seen = state("facts", ())
#show <alta-facts>: it => {
  seen.update(l => l + ("",))
  show text: t => {
    seen.update(l => l.slice(0, -1) + (l.last() + t.text,))
    t
  }
  it
}

#alta(cv)
#show: altacv
#alta(cv)
#context {
  let lines = (
    "Acme · Part-time contract",
    "Acme · Locum",
    "Acme",
    "Acme",
  )
  assert.eq(seen.final(), lines + lines)
}
