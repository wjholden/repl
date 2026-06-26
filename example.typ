#import "repl.typ": input, output, repl

It's a REPL formatter!

#repl(
  input("1+1"),
  output("2"),
)

// You can pass strings (`str`) or `raw` blocks to the `input` and `output` functions.

The `repl()` function takes `input()` and `output()`. Pass strings to `input()` and `output()`.
If you want to continue line numbering then you have to do it yourself with the `start` parameter.

#repl(
  start: 2,
  input("print(\"Hello world!\")"),
  output("Hello world!"),
)

The REPL will pass the `lang` parameter to the `raw` blocks that format code. If the language is set, then it will be shown on the right side of the first item. Typst is not case-sensitive with language names.

#repl(
  input("[bool(obj) for obj in [[], {}, None]]"),
  output("[False, False, False]"),
  input("a = 0"),
  lang: "Python",
  start: 3,
)

Since not all inputs produce outputs, you do not need to follow every `input()` with an `output()`. (There's nothing stopping you from creating consecutive outputs or outputs with no inputs, but it wouldn't make any sense.)

#repl(
  input("
  import torch
  "),
  input("
  torch.ones(2,3)
  "),
  output(
    "
  tensor([[1., 1., 1.],
          [1., 1., 1.]])
  ",
  ),
  start: 5,
  lang: "Python",
)

Some authors bold inputs. I think it looks better for single-line inputs than multi-line inputs, so there are separate `bold_single_line_inputs` and `bold_multi_line_inputs` that you can set separately.

#repl(
  input("def mean(x):
  sum(x) / len(x)"),
  input("mean([10,100,1000])"),
  output("370.0"),
  lang: "Python",
  start: 7,
  bold_single_line_inputs: false,
  bold_multi_line_inputs: true,
)

You can suppress code formatting of outputs with `plain_output`.

#repl(
  input("rand(5,5)"),
  output(
    "5×5 Matrix{Float64}:
0.090369  0.47048   0.728902   0.0163715  0.773492
0.109147  0.879244  0.984125   0.5725     0.276947
0.104994  0.882785  0.815627   0.449114   0.936808
0.197469  0.753477  0.820653   0.845309   0.433656
0.876944  0.809315  0.0965892  0.985375   0.496222",
  ),
  lang: "Julia",
  bold_single_line_inputs: true,
  plain_output: true,
)

Why? I'm writing a book that shows input and output from multiple programming languages. I want them to have a consistent format, even though the REPL for each language looks slightly different.

#figure(
  repl(
    input("x <- -10:10"),
    input("y <- x^2"),
    input("summary(lm(y ~ x))"),
    output(
      "Call:
lm(formula = y ~ x)

Residuals:
   Min     1Q Median     3Q    Max
-36.67 -27.67 -11.67  27.33  63.33

Coefficients:
              Estimate Std. Error t value Pr(>|t|)
(Intercept)  3.667e+01  7.498e+00    4.89 0.000102 ***
x           -1.536e-15  1.238e+00    0.00 1.000000
---
Signif. codes:  0 ‘***’ 0.001 ‘**’ 0.01 ‘*’ 0.05 ‘.’ 0.1 ‘ ’ 1

Residual standard error: 34.36 on 19 degrees of freedom
Multiple R-squared:  6.302e-32, Adjusted R-squared:  -0.05263
F-statistic: 1.197e-30 on 1 and 19 DF,  p-value: 1",
    ),
    lang: "R",
    style: "IPython",
  ),
  caption: [This is a caption for a block of R code. I realize that the R REPL does not look exactly like this.],
)<r>

Wrap the whole thing in a `figure` if you want captions or references, as shown in @r.
