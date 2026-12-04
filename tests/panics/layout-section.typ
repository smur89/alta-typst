// expect: Unknown layout[].right key(s): "jobs"
#import "/lib.typ": alta

#alta(
  (basics: (name: "Jane Doe")),
  preferences: (
    layout: ((left: ("work",), right: ("jobs",)),),
  ),
)
