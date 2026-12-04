// expect: The header's images (`header-images`, or cv-header()'s `images`) don't place the photo: add `auto` where it goes
#import "/lib.typ": alta, avatar-placeholder

#alta(
  (basics: (name: "Jane Doe", image: avatar-placeholder)),
  preferences: (
    header-images: (right: (image("/examples/logo.svg", alt: "Acme"),)),
  ),
)
