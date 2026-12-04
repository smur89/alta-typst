// `preferences.header-images` places the photo (`auto`) and other
// images, uncropped at the photo's height, on each side of the header's
// text, in page order. The QR code takes the side without the photo,
// at the page's edge. Standalone, then in the template:
//
//   1. Photo left; a logo, then the QR, on the right.
//   2. A logo left of the text, the photo right: the QR, the page's
//      edge, before the logo.
//   3. A logo on each side of a CV without a photo: the QR on the
//      left.
//   4. `auto` with no `basics.image`: only the logo and the QR draw.
//   5. `cv-header(images: ..)` in markup.

#import "../lib.typ": alta, altacv, avatar-placeholder, cv-header

#let logo = image("../examples/logo.svg", alt: "Acme Corp")
#let cv = (
  basics: (
    name: "Jane Doe",
    label: "Engineer",
    url: "https://jane.dev",
    image: avatar-placeholder,
  ),
)
#let no-photo = (basics: cv.basics + (image: ""))
#let documents = (
  (cv, (left: (auto,), right: (logo,))),
  (cv, (left: (logo,), right: (auto,))),
  (no-photo, (left: (logo,), right: (logo,))),
)

#for (cv, images) in documents {
  alta(cv, preferences: (header-images: images, qr-code: auto))
  pagebreak()
}
#alta(
  (basics: (name: "Jane Doe", url: "https://jane.dev")),
  preferences: (header-images: (left: (auto,), right: (logo,)), qr-code: auto),
)

#pagebreak()
#show: altacv

#for (cv, images) in documents {
  alta(cv, preferences: (header-images: images, qr-code: auto))
  pagebreak()
}
#cv-header(
  name: "Jane Doe",
  photo: image("../assets/avatar-placeholder.svg", alt: "Jane Doe"),
  images: (left: (logo, auto), right: ()),
  qr: "https://jane.dev",
)
