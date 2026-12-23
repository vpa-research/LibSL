#let color-for-class = (
  punctuation: none,
  bracket: none,
  operator: oklch(75%, 100%, 100deg),
  keyword: (
    fill: oklch(60%, 50%, 300deg),
    weight: "bold",
  ),
  "name/generic": none,
  "name/type": oklch(60%, 50%, 270deg),
  path: oklch(50%, 100%, 170deg),
  string-lit: oklch(50%, 100%, 170deg),
  char-lit: oklch(60%, 100%, 175deg),
  int-lit: oklch(60%, 50%, 210deg),
  float-lit: oklch(60%, 50%, 210deg),
  null-lit: oklch(60%, 50%, 300deg),
  at: oklch(60%, 50%, 300deg),
  whitespace: none,
  line-comment: (
    fill: luma(30%),
    style: "italic",
  ),
  block-comment: (
    fill: luma(30%),
    style: "italic",
  ),
  unknown: none,
  invalid: red,
)

#let highlight-libsl = {
  if "highlight" in sys.inputs {
    import plugin(sys.inputs.highlight): highlight

    it => {
      let lines = cbor(highlight(bytes(it.text)))

      show raw.line: it => {
        if (
          "children" in it.body.fields()
          and it.body.children.at(0).func() == metadata
        ) {
          it
        } else {
          let body = lines
            .at(it.number - 1)
            .map(it => {
              let c = color-for-class.at(it.class)

              if c == none {
                it.text
              } else if type(c) == color {
                text(it.text, fill: c)
              } else {
                text(it.text, ..c)
              }
            })
            .join[]

          raw.line(
            it.number,
            it.count,
            it.text,
            [#metadata(none)#body],
          )
        }
      }

      it
    }
  } else {
    it => it
  }
}
