// expect: Unknown layout[] key(s): "middle". Supported: "left", "right".
#import "/lib.typ": alta

#alta(
  (basics: (name: "Jane Doe")),
  preferences: (
    layout: ((left: ("work",), middle: ("skills",)),),
  ),
)
