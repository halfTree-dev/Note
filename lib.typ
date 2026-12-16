#import "@preview/ctheorems:1.1.3": thmbox, thmrules
#import "@preview/codly:1.3.0": codly-init
#import "@preview/ilm:2.0.0": ilm
#import "@preview/cetz:0.5.3"
#import "@preview/cetz-plot:0.1.4"

// 定理环境
#let theorem = thmbox("theorem", "定理", fill: rgb("#eeffee"), breakable: true)
#let definition = thmbox("definition", "定义", fill: rgb("#eefaff"), breakable: true)
#let example = thmbox("example", "例题", fill: rgb("#ffffee"), breakable: true)

// cetz 自定义函数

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

// 报告级样式
#let report-style(body) = {
  show: chapter-style

  set text(size: 10.5pt)
  set par(justify: true, first-line-indent: (amount: 2em, all: true), leading: 0.75em, spacing: 1.35em)

  show heading.where(level: 1): set align(center)
  show heading.where(level: 1): set text(size: 16pt)
  show heading.where(level: 1): set block(above: 1.35em, below: 1em)

  show heading.where(level: 2): set align(left)
  show heading.where(level: 2): set text(size: 12pt)
  show heading.where(level: 2): set block(above: 1.35em, below: 1em)
  body
}


