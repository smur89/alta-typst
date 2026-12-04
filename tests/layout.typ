// `preferences.layout` in the template: a split stretch, a section
// across the page, then a split row with only a right side, which
// keeps its left column, empty.
// `tests/section-order.typ` has the standalone rows.

#import "/lib.typ": alta, altacv

#show: altacv

#alta(json("/template/resume.json"), preferences: (
  layout: (
    (left: ("work",), right: ("skills", "languages")),
    "projects",
    (right: ("education", "interests")),
  ),
))
