// expect: layout[] must be a section key (e.g. "publications") or a split row
#import "/lib.typ": alta

#alta((basics: (name: "Jane Doe")), preferences: (layout: (("work",),)))
