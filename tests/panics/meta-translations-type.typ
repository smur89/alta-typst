// expect: meta.translations[].url must be a string, got: 1
#import "/lib.typ": alta

#alta((meta: (translations: ((language: "ga", url: 1),))))
