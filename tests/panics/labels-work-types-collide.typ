// expect: labels.work-types has keys that collide after lowercasing (matching is case-insensitive): "Contract" and "contract"
#import "/lib.typ": alta

#alta((:), labels: (work-types: (Contract: "Gig", contract: "Gig")))
