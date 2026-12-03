// expect: work[].type must be a string, got: 1
#import "/lib.typ": alta

#alta((work: ((name: "Acme", type: 1),)))
