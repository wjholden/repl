// Motivation: https://www.reddit.com/r/typst/comments/1t1h1s1/typesetting_repl_input_and_output/

#let io(dir, code) = {
  assert(type(code) == str)
  (dir: dir, value: raw(code.trim(), block: true))
}

#let input(code) = {
  io("input", code)
}

#let output(code) = {
  io("output", code)
}

#let fmt_io(i, io, bold_input: false, style) = (
  {
    assert(lower(style) == "ipython", message: "IPython is the only supported REPL style.")

    if io.dir == "input" {
      (raw("In [" + str(i) + "]: ", block: true), if bold_input { strong(io.value) } else { io.value })
    } else {
      (raw("Out[" + str(i) + "]: ", block: true), io.value)
    }
  }
)

#let repl(
  ..items,
  start: 1,
  bold_single_line_inputs: false,
  bold_multi_line_inputs: false,
  lang: none,
  show_lang: true,
  style: "ipython", /* maybe future use */
  plain_output: false,
  breakable: true,
  stroke: 1pt,
  inset: 5pt,
) = (
  {
    let i = start - 1
    block(breakable: breakable, stroke: stroke, inset: inset)[
      #grid(
        align: left,
        columns: (auto, 1fr, auto),
        row-gutter: 0.2em,
        ..for (e, item) in items.pos().enumerate() {
          if item.dir == "input" {
            i += 1
          }

          if lang != none and not (item.dir == "output" and plain_output) {
            item.value = raw(item.value.text, lang: lang, block: true)
          }

          if (
            item.dir == "input"
              and (
                (bold_single_line_inputs and not item.value.text.contains("\n"))
                  or (bold_multi_line_inputs and item.value.text.contains("\n"))
              )
          ) {
            item.value = strong(item.value)
          }

          let a = fmt_io(i, item, style)

          if e == 0 and not lang == none and show_lang {
            a.push(rect(outset: (y: 5pt), inset: (y: 0pt))[#lang])
          } else {
            a.push("")
          }

          // Insert a blank row over inputs after the first.
          if item.dir == "input" and e > 0 {
            a = ("", "", "") + a
          }
          a
        }
      )]
  }
)
