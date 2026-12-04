// expect: preferences.layout and left-column-sections both place the sections: use `layout` alone
#import "/lib.typ": alta

#alta(
  (basics: (name: "Jane Doe")),
  preferences: (
    layout: ("work",),
    left-column-sections: ("skills",),
  ),
)
