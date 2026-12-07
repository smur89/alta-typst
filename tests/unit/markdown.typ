// JSON Resume's inline Markdown, as `@jsonresume/utils` reads it (its
// own test cases, where they apply): marks become content, text that
// only looks like Markdown stays as written, and only `http`, `https`
// and `mailto` links link. Then where `alta()` reads it: the spec's
// prose fields, standalone, in the template, and through `resume()`
// given the raw CV; volunteer highlights keep their marks.

#import "/lib.typ": adapter, alta, altacv
#import "/adapter/json-resume.typ": resume
#import "/internal/util/markdown.typ": _inline-markdown as md
#import "_plain.typ": plain
// Bold as `*…*`, emphasis and code as their text, a link as
// `label<url>`, so a check pins each mark.
#let shape(c) = if type(c) == str {
  c
} else if c.func() == emph {
  "_" + shape(c.body) + "_"
} else if c.func() == strong {
  "*" + shape(c.body) + "*"
} else if (
  c.func() == raw
) {
  "`" + c.text + "`"
} else if c.func() == link {
  shape(c.body) + "<" + c.dest + ">"
} else if c.has("children") {
  c.children.map(shape).join()
} else if c.has(
  "child",
) {
  shape(c.child)
} else {
  plain(c)
}

// Marks.
#assert.eq(
  shape(md("Cut costs **40%** with [Rust](https://rust-lang.org)")),
  "Cut costs *40%* with Rust<https://rust-lang.org>",
)
#assert.eq(
  shape(md("__bold__ and _soft_ and *soft*")),
  "*bold* and _soft_ and _soft_",
)
#assert.eq(
  shape(md("[**big** win](mailto:a@b.co)")),
  "*big* win<mailto:a@b.co>",
)
#assert.eq(shape(md("Run `make check`")), "Run `make check`")

// Text that only looks like Markdown.
#assert.eq(md("No marks here"), "No marks here")
#assert.eq(
  shape(md("snake_case_name and file_name.txt")),
  "snake_case_name and file_name.txt",
)
#assert.eq(shape(md("5 * 3 * 2 = 30")), "5 * 3 * 2 = 30")
#assert.eq(shape(md("\\*not emphasis\\*")), "*not emphasis*")
#assert.eq(shape(md("`**not bold**`")), "`**not bold**`")
#assert.eq(shape(md("# Heading")), "# Heading")

// Unsafe links show their label; a closing bracket outside the URL
// stays text.
#assert.eq(shape(md("[click](javascript:alert(1))")), "click)")
#assert.eq(shape(md("[a](https://x.co/a*b*)")), "a<https://x.co/a*b*>")

// Content, `none` and other values pass through.
#assert.eq(md([*kept*]), [*kept*])
#assert.eq(md(none), none)

// Where it's read: bold in the spec's prose fields, two per render;
// a volunteer highlight's marks stay.
#let cv = (
  basics: (name: "Jo", summary: "A **summary**."),
  work: ((name: "Acme", position: "Eng", highlights: ("A **highlight**",)),),
  volunteer: (
    (
      organization: "Dojo",
      position: "Mentor",
      highlights: ("Still **literal**",),
    ),
  ),
)
#let bold = state("bold", 0)
#show strong: it => {
  bold.update(n => n + 1)
  it
}
#alta(cv)
#context assert.eq(bold.get(), 2, message: "standalone")
#show: altacv
#alta(cv)
#context assert.eq(bold.get(), 4, message: "in the template")
#resume(cv)
#context assert.eq(bold.get(), 6, message: "through resume() given the raw CV")

// adapter.markdown: the CV with only its prose fields read.
#let read = adapter.markdown(cv)
#assert.eq(type(read.basics.summary), content)
#assert.eq(type(read.work.first().highlights.first()), content)
#assert.eq(read.volunteer, cv.volunteer)
