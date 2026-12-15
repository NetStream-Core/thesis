// Базовое оформление по ГОСТ 7.32-2017; требования кафедры проверяются отдельно.
#let thesis(body) = {
set text(lang: "ru", font: "Times New Roman", size: 14pt, fill: black, overhang: false)
// Высота строки: 0.8em + 0.2em + 0.5em = 1.5em (21 pt при 14 pt).
set text(top-edge: 0.8em, bottom-edge: -0.2em)
set par(justify: true, first-line-indent: (amount: 1.25cm, all: true), leading: 0.5em, spacing: 0.5em)
set page(paper: "a4", margin: (left: 30mm, right: 15mm, top: 20mm, bottom: 20mm), number-align: center + bottom)
set heading(numbering: "1.1")
show heading: it => {
  set text(size: 14pt, weight: "bold", hyphenate: false)
  set par(first-line-indent: 0pt)
  if it.numbering == none {
    block(width: 100%, above: 21pt, below: 21pt)[#align(center, it.body)]
  } else {
    block(above: 21pt, below: 21pt, inset: (left: 1.25cm))[
      #context counter(heading).display(it.numbering) #it.body
    ]
  }
}
set figure(numbering: "1", supplement: [Рисунок])
show figure.where(kind: table): set figure(supplement: [Таблица])
set figure.caption(separator: [ — ])
show figure.where(kind: table): set figure.caption(position: top)
show figure.caption: it => {
  set par(first-line-indent: 0pt, justify: false)
  if it.kind == table { align(left, it) } else { align(center, it) }
}
set table(inset: 5pt, stroke: 0.5pt)
show table: set text(size: 12pt)
show table: set par(first-line-indent: 0pt, leading: 0.3em)
set math.equation(numbering: "(1)")
show raw: set text(font: "Consolas", size: 12pt)
set cite(style: "gost-r-705-2008-numeric")
body
}
#let structural(title, outlined: true) = {
  heading(level: 1, numbering: none, outlined: outlined, upper(title))
}
