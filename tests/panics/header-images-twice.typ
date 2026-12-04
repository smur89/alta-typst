// expect: header-images lists the photo (`auto`) more than once.
#import "/lib.typ": alta

#alta(
  (basics: (name: "Jane Doe")),
  preferences: (
    header-images: (left: (auto,), right: (auto,)),
  ),
)
