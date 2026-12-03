// expect: skills[].custom.altacv.rating must be between 0 and 5, got: 6
#import "/lib.typ": alta

#let skill = (name: "Infra", keywords: ("AWS",), custom: (altacv: (rating: 6)))
#alta((skills: (skill,)))
