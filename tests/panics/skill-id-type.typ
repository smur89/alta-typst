// expect: skills[].id must be a string, got: 7
#import "/lib.typ": alta

#alta((skills: ((name: "Go", id: 7, keywords: ("gRPC",)),)))
