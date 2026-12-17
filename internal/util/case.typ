// Recasing content: title case (each word's initial a capital, the
// rest lower case) and sentence case (only the first word's initial a
// capital). Typst's `upper` and `lower` are styles; these rewrite the
// text, so they walk the content and keep its markup (`*bold*`, a
// link) and labels. Elements they can't rebuild (styled content, a
// box) stay as they are.

// A letter, a combining mark or a digit: what a word is made of.
#let _word-char = regex(`^[\p{L}\p{M}\p{N}]`.text)

// Each word start's capital or not, by `mode` and whether it's the
// first word.
#let _initial(mode, first) = mode == "title" or first

// `s` recased, from `state` (`first`: no word seen yet; `in-word`: the
// last character continued a word), returning the new string and
// state. An apostrophe inside a word (`don't`) keeps the word going,
// so its tail isn't a new word.
#let _recase-str(s, mode, state) = {
  let out = ""
  let (first, in-word) = state
  for c in s.clusters() {
    if c.match(_word-char) != none {
      out += if in-word {
        lower(c)
      } else if _initial(mode, first) {
        upper(c)
      } else {
        lower(c)
      }
      if not in-word { first = false }
      in-word = true
    } else {
      out += c
      in-word = in-word and c in ("'", "’")
    }
  }
  (out, (first: first, in-word: in-word))
}

// The elements rebuilt around a recased `body`: their other fields
// pass back by name.
#let _body-funcs = (strong, emph, underline, overline, strike, highlight)

#let _recase-content(it, mode, state) = {
  if type(it) == str { return _recase-str(it, mode, state) }
  let fields = it.fields()
  let _ = fields.remove("label", default: none)
  let (new, state) = if it.func() == text {
    let (s, state) = _recase-str(fields.remove("text"), mode, state)
    (text(..fields, s), state)
  } else if it.has("children") {
    let children = ()
    for child in it.children {
      let (c, s) = _recase-content(child, mode, state)
      children.push(c)
      state = s
    }
    (children.join(default: []), state)
  } else if it.func() == smartquote {
    // A single quote between letters is an apostrophe: the word
    // continues. `double` is unset in `#smartquote()`, which is
    // double by default.
    let double = it.at("double", default: true)
    (it, state + (in-word: state.in-word and not double))
  } else if it.func() in _body-funcs {
    let (body, state) = _recase-content(fields.remove("body"), mode, state)
    ((it.func())(..fields, body), state)
  } else if it.func() == link {
    let (body, state) = _recase-content(it.body, mode, state)
    (link(it.dest, body), state)
  } else {
    // A space, a line break or an element kept as it is: a word ends.
    return (it, state + (in-word: false))
  }
  if it.has("label") { new = [#new#it.label] }
  (new, state)
}

// `body` (a string or content) in `mode`: `"title"` or `"sentence"`.
#let _recase(body, mode) = {
  if body == none { return none }
  _recase-content(body, mode, (first: true, in-word: false)).first()
}

/// `body` in title case: each word's initial a capital, the rest lower
/// case (`Work Experience`), its markup kept. For the theme's
/// `case.section`: `altacv.with(theme: (case: (section: title-case)))`.
///
/// - body (str, content, none): The text to recase.
/// -> str, content, none
#let title-case(body) = _recase(body, "title")

/// `body` in sentence case: only the first word's initial a capital,
/// the rest lower case (`Work experience`), its markup kept. For the
/// theme's `case.section`, as `title-case` is.
///
/// - body (str, content, none): The text to recase.
/// -> str, content, none
#let sentence-case(body) = _recase(body, "sentence")
