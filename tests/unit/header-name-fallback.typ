// A CV without `basics.name`: the header's name line is the document's
// title, in the template and standalone, and with no title there is
// none. Its photo's alt text is that title, as text.

#import "/lib.typ": alta, altacv, avatar-placeholder

#let alts = state("alts", ())
#show image: it => {
  alts.update(a => a + (it.alt,))
  it
}
#let cv = (basics: (label: "Engineer", image: avatar-placeholder))

#alta(cv)
#context assert.eq(
  query(selector(<alta-name>).before(here())),
  (),
  message: "a name line, no title",
)

#set document(title: "Jo Bloggs")
#alta(cv)
#show: altacv
#alta(cv)
#context {
  assert.eq(query(<alta-name>).len(), 2, message: "no name line from the title")
  assert.eq(alts.final(), (none, "Jo Bloggs", "Jo Bloggs"))
}
