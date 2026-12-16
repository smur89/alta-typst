// expect: theme.case.section must be one of "upper", "lower", "small-caps", "title", "sentence", "as-is", got: "bold"
#import "/lib.typ": altacv

#show: altacv.with(theme: (case: (section: "bold")))
