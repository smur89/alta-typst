// An entry's `skills`, resolved (`adapter.entry-skills`) and drawn as
// tags in every entry section, standalone and in the template.

#import "/lib.typ": adapter, alta, altacv
#import "_plain.typ": plain

#let groups = (
  (id: "ts", name: "TypeScript", keywords: ("React",)),
  (name: "Backend", keywords: ("Go",)),
  (id: "infra", keywords: ("AWS",)),
)
#let skills(..items) = adapter.entry-skills((skills: items.pos()), groups)

#assert.eq(skills("ts", "Backend"), ("TypeScript", "Backend"))
#assert.eq(skills("Rust"), ("Rust",), message: "unmatched, as written")
#assert.eq(skills((name: "Go", level: "Expert")), ("Go",))
#assert.eq(
  skills("ts", "TypeScript", "ts"),
  ("TypeScript",),
  message: "no repeats",
)
#assert.eq(skills("infra"), ("infra",), message: "a nameless group, as written")
#assert.eq(skills((level: "Expert")), (), message: "a nameless object, dropped")
#assert.eq(adapter.entry-skills((:), groups), ())

// Every entry section draws them as tags (`<alta-tag>`; the skills
// section's group names are category tags), in both renders.
#let cv = (
  skills: groups,
  work: ((name: "Acme", position: "Eng", skills: ("ts",)),),
  volunteer: (
    (organization: "Dojo", position: "Mentor", skills: ("Backend",)),
  ),
  education: ((institution: "TIT", studyType: "MSc", skills: ("ts",)),),
  projects: ((name: "P", skills: ("Rust",)),),
)
#alta(cv)
#show: altacv
#alta(cv)
#context {
  let tags = query(<alta-tag>).map(t => plain(t).trim())
  let count(name) = tags.filter(t => t == name).len()
  assert.eq(
    ("TypeScript", "Backend", "Rust").map(count),
    (4, 2, 2),
    message: "work and education; volunteer; the project, in each render",
  )
}
