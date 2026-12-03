// JSON Resume's conformance suite (tests/fixtures/, from
// `@jsonresume/schema`): the vendored schema judges each resume case
// as the manifest says, and `alta()` renders each valid one, in the
// template and standalone, minus unknown top-level keys, which panic
// by design. Hidden: the PDF/A check would fail on glyphs CI's fonts
// lack (unicode.json's CJK name), which is not what this tests.

#import "/lib.typ": alta, altacv
#import "@preview/gairm-import:1.0.0": parse, schema-from-json-schema, validate

#let dir = "/tests/fixtures/json-resume-conformance/"
#let json-schema = json("/template/resume.schema.json")
#let schema = schema-from-json-schema(json-schema)
#let manifest = json(dir + "manifest.json")
#let cases = manifest.cases.filter(c => c.schema == "resume")
#assert(cases.len() > 0, message: "no resume cases in the manifest")

#for case in cases {
  let errors = validate(schema, path(dir + case.file))
  assert(
    (errors == ()) == case.valid,
    message: case.file
      + " should be "
      + (if case.valid { "valid" } else { "invalid" })
      + ": "
      + case.description
      + " "
      + repr(errors),
  )
}

#let known = json-schema.properties.keys()
#let cvs = (
  cases
    .filter(c => c.valid)
    .map(c => parse(schema, path(dir + c.file))
      .pairs()
      .filter(((key, _)) => key in known)
      .to-dict())
)

#for cv in cvs { hide(alta(cv)) }

#show: altacv
#for cv in cvs { hide(alta(cv)) }
