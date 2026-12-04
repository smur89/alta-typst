// expect: preferences.header-images and photo-position both place the photo
#import "/lib.typ": alta

#alta(
  (basics: (name: "Jane Doe")),
  preferences: (
    header-images: (left: (auto,)),
    photo-position: left,
  ),
)
