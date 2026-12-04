// expect: Unknown header-images key(s): "top". Supported: "left", "right".
#import "/lib.typ": alta

#alta(
  (basics: (name: "Jane Doe")),
  preferences: (
    header-images: (top: (auto,)),
  ),
)
