// expect: work[].skills must be an array of skill names or skill dictionaries, got: ("Go", 3)
#import "/lib.typ": alta

#alta((work: ((name: "Acme", skills: ("Go", 3)),)))
