#import "../../../lib.typ": theorem, definition, example, chapter-style
#show: chapter-style

== 排版软件

=== Typst

Typst 是一个可编程标记语言，相当适合用来排版。在 Typst 中，可以使用类 Markdown 的算法引入排版格式。

Typst 作为标记语言，一切内容都是元素。例如一段文本是一个 `text` 元素实例，一段使用 `=` 声明的标题是一个 `heading` 元素实例。一段 `$ vec(a, b) $ ` 是一个 `math.equation` 元素实例。

要创建元素，可以使用元素函数，如使用 `heading()` 函数创建 `heading` 元素，以下的两段代码是等价的

```typ
= 你好
#heading([你好], level: 1)
```

==== Typst 重要关键字

除基本标记符号以外，以下关键字和语句在排版中有重要作用。

- `let`

```typ
#let theorem = thmbox("theorem", "定理", fill: rgb("#eeffee"), breakable: true)
#let custom-style(body) = {
  body
}
```

`let` 可以将某个数值、函数或内容等元素声明别名。

- `set`

```typ
#set text(lang: "zh", font: "Microsoft YaHei UI")
```

`set` 指定某类元素在当前作用域下，构造的所有同类实例的默认参数。
例如上述语句，所有接下来创建 `text` 实例的 `lang` 字段默认值将是 `zh`，除非另有指定。

- `show`

```typ
#show heading: it => it.body
#show: thmrules
```

`show` 有两种使用方法，替换或打包执行

`#show [函数] : [表达式]` 将会令下文使用该函数构造的元素实例替换为表达式的值；

`#show : [函数]` 将会将所有下文打包为函数的 body 参数，并执行该函数。

- `import`

```typ
#import "../../../lib.typ": theorem, definition, example
```

`import` 从指定文件中，提取某些模块，并不携带其它规则。

- `include`

```typ
#include "src/工科数学/微积分/main.typ"
```

`include` 将将所有位于文件中的内容原地展开到当前文件。

==== Typst 第三方库

以下介绍一些 Typst 第三方库及其作用原理。

- ctheorems

thmbox 是一个函数，根据传入的文本内容，其返回一个 figure，具备定理框的样式，将用户文本置放到对应框内。故调用 thmbox 可以制造定理环境。

thmrules 是一个函数，将调用 show 根据设置替换 thmbox 文本打造特定样式，启用之使用 show 的打包执行功能，将下文输入该函数
```typ
#show: thmrules
```

- codly

codly-init 是一个函数，该函数将调用 show 根据设置替换 raw 代码块打造特定样式，因此，调用时使用 show 的打包执行功能，将下文输入该函数
```typ
#let code-style(body) = {
  show: codly-init.with()
  body
}
```

==== 本手册的排版策略

```typ
#import "@preview/ctheorems:1.1.3": thmbox, thmrules
#import "@preview/codly:1.3.0": codly-init
#import "@preview/ilm:2.0.0": ilm

#let theorem = thmbox("theorem", "定理", fill: rgb("#eeffee"), breakable: true)
#let definition = thmbox("definition", "定义", fill: rgb("#eefaff"), breakable: true)
#let example = thmbox("example", "例题", fill: rgb("#ffffee"), breakable: true)

// 代码块美化
#let code-style(body) = {
  show: codly-init.with()
  body
}

// 章节级样式
#let chapter-style(body) = {
  set text(lang: "zh", font: "Microsoft YaHei UI")
  set math.vec(delim: "[")
  show: code-style
  show: thmrules
  body
}

// 书级样式
#let book-style(
  body,
  title: [笔记本],
  authors: (),
  abstract: [],
  bibliography-src: none,
  figure-index: (enabled: false),
  table-index: (enabled: false),
  listing-index: (enabled: false),
) = {
  set text(lang: "zh", font: "Microsoft YaHei UI")
  set math.vec(delim: "[")
  show: code-style
  show: ilm.with(
    title: title,
    authors: authors,
    abstract: abstract,
    bibliography: bibliography-src,
    figure-index: figure-index,
    table-index: table-index,
    listing-index: listing-index,
  )
  show: thmrules
  body
}

```

首先，使用 `let` 定义 `thmbox` 的别名，为不同的用途定义不同的函数；然后，定义两个样式函数，接受整个下文作为参数；对于单独分立文件而言，针对其预览需求，对文件单独使用 chapter-style 样式，应用 code-style 和 thmrules 即可；对于整个笔记本而言，使用 book-style 样式，在先前的基础上再加入 ilm 的应用。

主要的 main.typ 的样式引用

```typ
#import "lib.typ": book-style
#show: book-style.with(
  title: [笔记本],
  authors: "half-tree",
  abstract: [],
  bibliography-src: bibliography("refs.bib"),
  figure-index: (enabled: true),
  table-index: (enabled: true),
  listing-index: (enabled: true),
)

#include ".../main.typ"
```

每分立文档 main.typ 的样式引用

```typ
#import "../../../lib.typ": theorem, definition, example, chapter-style
#show: chapter-style
```

在分立文档预览中，其受到 chapter-style 的影响；在总文档预览中，其同时受到 chapter-style 和 book-style 的影响。但由于后者和前者除 ilm 外设置均一致，所以没有影响，总文档仍然可以正常排版。

==== 使用 cetz 在 Typst 中进行简单绘图

在 `lib.typ` 中含有
```typ
#import "@preview/cetz:0.5.3"
```

可以在章节中使用
```typ
#import "../../../lib.typ": chapter-style, cetz
```
来引用 cetz 并启用绘图功能。

使用
```typ
#cetz.canvas({
  let arrow((x1, y1), (x2, y2), label: none, ..args) = {
    cetz.draw.line((x1, y1), (x2, y2), mark: (end: "stealth"), ..args)
    if label != none {
      cetz.draw.content(((x1, y1), 50%, (x2, y2)), label, fill: white, padding: 3pt)
    }
  }

  let node((x, y), r: 0.08) = cetz.draw.circle((x, y), radius: r, fill: black, stroke: none)

  import cetz.draw: *

})
```
结构创建画布，然后开始绘制，简单操作可以参考以下部分：https://cetz-package.github.io/docs/tutorials/karl。

更复杂的操作可以参考本文档所在目录下 `refs/` 目录中的 `cetz-manual.pdf`。

在本文档中，自定义了一些常用函数
```typ
// 绘制箭头
#let arrow(
  (x1, y1), (x2, y2),
  label: none,
  label-offset: 0,
  arrowhead: "end",
  ..args
) = {
  let mark = if arrowhead == "mid" {
    (end: "stealth", pos: 50%, shorten-to: none)
  } else {
    (end: "stealth")
  }
  cetz.draw.line((x1, y1), (x2, y2), mark: mark, ..args)
  if label != none {
    let mx = (x1 + x2) / 2
    let my = (y1 + y2) / 2
    let dx = x2 - x1
    let dy = y2 - y1
    let len = calc.sqrt(dx * dx + dy * dy)
    let (nx, ny) = if len == 0 { (0, 1) } else { (-dy / len, dx / len) }
    cetz.draw.content(
      (mx + label-offset * nx, my + label-offset * ny),
      label,
      padding: 1pt,
      fill: if label-offset == 0 { white } else { none },
    )
  }
}

// 绘制点
#let node((x, y), r: 0.08, ..args) = cetz.draw.circle((x, y), radius: r, fill: black, stroke: none, ..args)
```

以下包含一些我制作的 cetz 的绘制样例

- 直接 II 型流图
```typ
#align(center)[
  #cetz.canvas({
    import cetz.draw: *

    set-style(stroke: 0.8pt)

    arrow((0, 0), (2, 0), label: $x[n]$, arrowhead: "mid", label-offset: 0.4)
    node((2, 0))
    arrow((2, 0), (4, 0), arrowhead: "mid")
    node((4, 0))
    arrow((4, 0), (6, 0), label: $b_0$, arrowhead: "mid", label-offset: 0.4)
    node((6, 0))
    arrow((6, 0), (8, 0), label: $y[n]$, arrowhead: "mid", label-offset: 0.4)

    for i in range(0, 4) {
      arrow((2, (i + 1) * (-1.5)), (2, i * (-1.5)), arrowhead: "mid")
      arrow((4, i * (-1.5)), (4, (i + 1) * (-1.5)), label: $z^(-1)$, arrowhead: "mid", label-offset: 0.4)
      arrow((6, (i + 1) * (-1.5)), (6, i * (-1.5)), arrowhead: "mid")

      node((2, (i + 1) * (-1.5)))
      arrow((4, (i + 1) * (-1.5)), (2, (i + 1) * (-1.5)), label: $a_#i$, arrowhead: "mid", label-offset: -0.4)
      node((4, (i + 1) * (-1.5)))
      arrow((4, (i + 1) * (-1.5)), (6, (i + 1) * (-1.5)), label: $b_#i$, arrowhead: "mid", label-offset: 0.4)
      node((6, (i + 1) * (-1.5)))
    }

    content((4, -7), $...$)
  })
]
```

- FFT 按时域 N = 8 蝶形运算图
```typ
#align(center)[
  #cetz.canvas({
    import cetz.draw: *
    let cross = (y_up, y_low, x_start, len, gain_in: none, gain_out: none) => {
      node((x_start + len/2, (y_up + y_low)/2))

      arrow(((x_start, y_up)), (x_start + len/4, y_up), arrowhead: "mid", label-offset: 0.4)
      arrow(((x_start, y_low)), (x_start + len/4, y_low), arrowhead: "mid", label-offset: 0.4, label: gain_in)

      line((x_start + len/4, y_up), (x_start + len*3/4, y_low))
      line((x_start + len/4, y_low), (x_start + len*3/4, y_up))

      arrow(((x_start + len*3/4, y_up)), (x_start + len, y_up), arrowhead: "end", label-offset: 0.4)
      arrow(((x_start + len*3/4, y_low)), (x_start + len, y_low), arrowhead: "end", label-offset: 0.4, label: gain_out)
    }

    // 频点
    for i in range(0, 8) {
      content((0, -i), $X[#i]$)
    }

    // 第一轮交叉
    for i in range(0, 4) {
      cross(-i, -i - 4, -4, 3.5, gain_in: $W_N^(#i)$)
    }

    // 第一轮偶序列
    for i in range(0, 4) {
      content((-4.5, -i), $X_e [#i]$)
    }
    // 第一轮奇序列
    for i in range(0, 4) {
      content((-4.5, -i - 4), $X_o [#i]$)
    }

    // 第二轮交叉
    for i in range(0, 2) {
      cross(-i, -i - 2, -8.45, 3.5, gain_in: $W_(N/2)^(#i)$)
    }
    for i in range(0, 2) {
      cross(-i - 4, -i - 6, -8.45, 3.5, gain_in: $W_(N/2)^(#i)$)
    }

    // 第二轮奇偶序列
    for i in range(0, 2) {
      content((-9, -i), $X_"ee" [#i]$)
    }
    for i in range(0, 2) {
      content((-9, -i - 2), $X_"eo" [#i]$)
    }
    for i in range(0, 2) {
      content((-9, -i - 4), $X_"oe" [#i]$)
    }
    for i in range(0, 2) {
      content((-9, -i - 6), $X_"oo" [#i]$)
    }

    // 第三轮交叉
    cross(0, -1, -13, 3.5, gain_in: $W_(N/4)^(0)$)
    cross(-2, -3, -13, 3.5, gain_in: $W_(N/4)^(0)$)
    cross(-4, -5, -13, 3.5, gain_in: $W_(N/4)^(0)$)
    cross(-6, -7, -13, 3.5, gain_in: $W_(N/4)^(0)$)

    // 输入序列
    let input_indexs = (0, 4, 2, 6, 1, 5, 3, 7)
    for i in range(0, 8) {
      let index = input_indexs.at(i)
      content((-13.5, -i), $x[#index]$)
    }
  })
]
```

可以使用 `cetz-plot:0.1.4` 进行函数图像的绘制，参考在此：https://typst.app/universe/package/cetz-plot/


- DTFT 和 DFT 效果演示
```typ
#align(center)[
  #cetz.canvas({
    import cetz.draw: *

    set-style(axes: (stroke: .5pt, tick: (stroke: .5pt)), legend: (stroke: none, orientation: ttb, item: (spacing: .3), scale: 80%))

    // 以 2 pi 为周期的三角波，在 [-pi, pi] 内
    // f(t) = cases(1 - abs(theta) * 4 / (3 pi)  theta in (-3 pi / 4, 3 pi / 4), 0  others)
    let tri(t) = {
      let theta = t - 2 * calc.pi * calc.floor((t + calc.pi) / (2 * calc.pi))
      if calc.abs(theta) < 3 * calc.pi / 4 { 1 - calc.abs(theta) * 4 / (3 * calc.pi) } else { 0 }
    }

    let xs = range(0, 8).map(k => k * 2 * calc.pi / 8)
    let dft = xs.map(x => (x, tri(x)))

    cetz-plot.plot.plot(size: (10, 5), x-tick-step: calc.pi, x-format: cetz-plot.plot.formats.multiple-of, y-tick-step: 1, y-min: -0.5, y-max: 1.5, legend: "inner-north", {
      // 制造 DTFT 图像
      // sample-at 在指定点额外采样获得尖锐的转折
      cetz-plot.plot.add(tri, domain: (-calc.pi, 3 * calc.pi), sample-at: (-calc.pi, -3 * calc.pi / 4, 0, 3 * calc.pi / 4, 5 * calc.pi / 4, 2 * calc.pi, 3 * calc.pi), label: [$"DTFT" X(e^(j omega))$], style: (stroke: 1pt + blue))

      // annotate 在图像上指定某点，然后将绘制坐标系的原点转到那里
      // 绘制表值直线
      cetz-plot.plot.annotate({
        for (x, y) in dft {
          if y > 0 { line((x, 0), (x, y), stroke: 1pt + red) }
        }
      })

      // DFT 采样点处的圆点
      cetz-plot.plot.add(dft, mark: "o", mark-size: .2, style: (stroke: none), mark-style: (fill: red), label: [$"DFT" X[k]$])
    })
  })
]
```