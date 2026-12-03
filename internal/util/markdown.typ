// JSON Resume's inline Markdown (1.8.0), as `@jsonresume/utils` reads
// it: `**strong**` or `__strong__`, `*emphasis*` or `_emphasis_` (an
// underscore only at a word's edge, so `snake_case` stays), `` `code` ``
// and `[links](https://…)`, keeping only `http`, `https` and `mailto`
// targets, labelled `<alta-internal-markdown-link>` for the template to
// style. A backslash makes a mark literal. Block syntax stays text.

// Read first, left to right, so no emphasis is read inside them: an
// escaped character, a code span, a link (its label gets its own pass).
#let _literal = regex(
  "\\\\([\\\\`*_\\[\\]()!#])|`([^`]+)`|\\[([^\\]]+)\\]\\(([^)\\s]+)\\)",
)
#let _strong = regex(
  "\\*\\*([^*\\s](?:[^*]*[^*\\s])?)\\*\\*|__([^_\\s](?:[^_]*[^_\\s])?)__",
)
#let _emphasis = regex(
  "\\*([^*\\s](?:[^*]*[^*\\s])?)\\*|_([^_\\s](?:[^_]*[^_\\s])?)_",
)
#let _word-char = regex("[\\p{L}\\p{N}_]")
#let _safe-url = regex("(?i)^(https?://|mailto:)")

// `text` split at `pattern`'s matches: each match through `on-match`,
// the text between through `on-text`, joined.
#let _split(text, pattern, on-match, on-text) = {
  let (parts, last) = text
    .matches(pattern)
    .fold(((), 0), ((parts, last), m) => (
      parts + (on-text(text.slice(last, m.start)), on-match(m)),
      m.end,
    ))
  (parts + (on-text(text.slice(last)),)).join()
}

// An underscore mark counts only between non-word characters.
#let _at-word-edge(text, m) = (
  (m.start == 0 or text.slice(m.start - 1, m.start).match(_word-char) == none)
    and (
      m.end == text.len()
        or text.slice(m.end).clusters().first().match(_word-char) == none
    )
)

#let _emphasised(text) = _split(
  text,
  _emphasis,
  m => {
    let (star, under) = m.captures
    if star != none { emph(star) } else if _at-word-edge(text, m) {
      emph(under)
    } else { m.text }
  },
  t => t,
)

#let _marked(text) = _split(
  text,
  _strong,
  m => strong(_emphasised(m.captures.find(c => c != none))),
  _emphasised,
)

// `value`'s inline Markdown as content; a string without any marks, or
// a non-string, as it is.
#let _inline-markdown(value) = {
  if type(value) != str or not value.contains(regex("[*_`\\[\\\\]")) {
    return value
  }
  _split(
    value,
    _literal,
    m => {
      let (escaped, code, label, url) = m.captures
      if escaped != none { escaped } else if code != none {
        raw(code)
      } else if url.match(_safe-url) != none {
        [#link(url, _marked(label))<alta-internal-markdown-link>]
      } else { _marked(label) }
    },
    _marked,
  )
}
