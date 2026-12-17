// expect: theme.case.section must be a function of the content (e.g. upper, lower, smallcaps, it => it), got: "upper"
#import "/lib.typ": altacv

#show: altacv.with(theme: (case: (section: "upper")))
