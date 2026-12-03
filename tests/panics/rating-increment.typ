// expect: skills[].custom.altacv.rating must be a multiple of 0.5, got: 2.3
#import "/lib.typ": alta

#let skill = (
  name: "Infra",
  keywords: ("AWS",),
  custom: (altacv: (rating: 2.3)),
)
#alta((skills: (skill,)))
