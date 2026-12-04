// expect: header-images.right must be an array of `auto` (the photo) and images
#import "/lib.typ": alta

#alta(
  (basics: (name: "Jane Doe")),
  preferences: (
    header-images: (right: (path("logo.png"),)),
  ),
)
