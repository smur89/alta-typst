// expect: layout lists "work" more than once; a section draws in one place.
#import "/lib.typ": alta

#alta(
  (basics: (name: "Jane Doe")),
  preferences: (
    layout: ((left: ("work",), right: ("skills",)), "work"),
  ),
)
