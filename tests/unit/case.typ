// `title-case` and `sentence-case` (`util/case.typ`), for the `case.section`
// token: words are runs of letters and digits, an
// apostrophe inside one doesn't start another, and markup and labels
// survive the rewrite.

#import "/lib.typ": sentence-case, title-case
#import "/internal/util/values.typ": _plain

#let check(body, title, sentence) = {
  assert.eq(_plain(title-case(body)), title)
  assert.eq(_plain(sentence-case(body)), sentence)
}

#check("WORK experience", "Work Experience", "Work experience")
#check("Publications & TALKS", "Publications & Talks", "Publications & talks")
#check("co-founder 2nd", "Co-Founder 2nd", "Co-founder 2nd")
#check("  über PROJECTS", "  Über Projects", "  Über projects")
#check([don't stop], "Don't Stop", "Don't stop")
#check([*bold* FIRST], "Bold First", "Bold first")
#check(
  [#link("https://example.com")[MY site] here],
  "My Site Here",
  "My site here",
)
#check([], "", "")
#assert.eq(title-case(none), none)
// A string stays a string; markup keeps its element and a label.
#assert.eq(title-case("AB"), "Ab")
#let recased = sentence-case([#strong(delta: 200)[AB]<x>])
#assert.eq(recased.func(), strong)
#assert.eq(recased.delta, 200)
#assert.eq(recased.label, <x>)
// `#smartquote()` leaves `double` unset, a double quote: it ends the
// word. A single one between letters is an apostrophe: it doesn't.
#let texts(body) = body.children.filter(c => c.func() == text).map(c => c.text)
#assert.eq(texts(title-case([foo#smartquote()BAR])), ("Foo", "Bar"))
#assert.eq(
  texts(title-case([foo#smartquote(double: false)BAR])),
  ("Foo", "bar"),
)
