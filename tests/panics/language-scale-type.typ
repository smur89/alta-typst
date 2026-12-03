// expect: languages[].scale.level must be a string, got: 1
#import "/lib.typ": alta

#alta((
  languages: ((language: "French", scale: (framework: "CEFR", level: 1)),),
))
