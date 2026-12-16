// Title and sentence case (`util/case.typ`), the `case.section`
// token's rewrites: words are runs of letters and digits, an
// apostrophe inside one doesn't start another, and markup and labels
// survive the rewrite.

#import "/internal/util/case.typ": _recase
#import "/internal/util/values.typ": _plain

#let check(body, title, sentence) = {
  assert.eq(_plain(_recase(body, "title")), title)
  assert.eq(_plain(_recase(body, "sentence")), sentence)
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
#assert.eq(_recase(none, "title"), none)
// A string stays a string; markup keeps its element and a label.
#assert.eq(_recase("AB", "title"), "Ab")
#let recased = _recase([#strong(delta: 200)[AB]<x>], "sentence")
#assert.eq(recased.func(), strong)
#assert.eq(recased.delta, 200)
#assert.eq(recased.label, <x>)
