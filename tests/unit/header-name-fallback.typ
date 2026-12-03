// A CV without `basics.name`: the header's name line is the document's
// title, in the template and standalone, and with no title there is
// none. Its photo's alt text is that title, as text.

#import "/lib.typ": alta, altacv, avatar-placeholder

#let names = state("names", ())
#show <alta-name>: it => {
  names.update(ns => ns + (it,))
  it
}
#let cv = (basics: (label: "Engineer", image: avatar-placeholder))

#alta(cv)
#context assert.eq(names.get(), (), message: "a name line with no title")

#set document(title: "Jo Bloggs")
#alta(cv)
#show: altacv
#alta(cv)
#context assert.eq(
  names.final().len(),
  2,
  message: "no name line from the title",
)
