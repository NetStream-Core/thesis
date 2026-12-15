#import "style.typ": *
#show: thesis
#set document(
  title: "Разработка системы детектирования и классификации сетевых атак методами машинного обучения в реальном времени",
  author: "Прытков Даниил Сергеевич",
)

// Титульный лист учитывается в общей нумерации страниц, но номер на нём не
// печатается — стандартное требование ГОСТ 7.32.
#set page(numbering: none)

#align(center)[
  #set par(first-line-indent: 0pt, leading: 3pt, spacing: 6pt, justify: false)
  #image("assets/common/logo.png", width: 5cm)
  #text(weight: "bold", size: 14pt)[
    МИНОБРНАУКИ РОССИИ
  ]

  #text(weight: "bold", size: 12pt)[
    федеральное государственное бюджетное образовательное учреждение высшего образования
  ]

  #text(weight: "bold", size: 12pt)[
    «Московский государственный технологический университет „СТАНКИН“»
  ]

  #block(width: 100%, [
    #align(center)[
      #text(weight: "bold", size: 12pt)[
        (ФГБОУ ВО «МГТУ „СТАНКИН“»)
      ]
    ]
    #line(length: 100%, stroke: 1pt + black)
  ])

  #grid(
    columns: (1fr, 1fr),
    column-gutter: 128pt,
    [#align(left)[
      #text(weight: "bold", size: 12pt)[
        Институт информационных систем и технологий
      ]
    ]],
    [#align(right)[
      #text(weight: "bold", size: 12pt)[
        Кафедра информационных технологий и вычислительных систем
      ]
    ]]
  )

  #v(1cm)

  #text(weight: "bold", size: 14pt)[
    Прытков Даниил Сергеевич
  ]

  #text(size: 12pt)[
    Выпускная квалификационная работа по направлению 09.03.01 «Информатика и вычислительная техника» \
    профиль подготовки "Программное обеспечение средств вычислительной техники и автоматизированных систем"
  ]

  #text(weight: "bold", size: 18pt)[
    Разработка системы детектирования и классификации сетевых атак методами машинного обучения в реальном времени
  ]

  #align(right)[
    #grid(
      columns: (4fr, 1fr),
      column-gutter: 12pt,
      align: bottom,
      [#text(size: 14pt)[Регистрационный номер №]],
      [#line(length: 100%, stroke: 0.5pt)]
    )
  ]

  #v(2cm)

  #grid(
    columns: (1fr, 1fr),
    row-gutter: 0.5cm,
    [#align(left)[
      #text(size: 12pt)[
        Заведующий кафедрой _ИТиВС_
      ]
    ]],
    [#align(right + bottom)[
      #grid(
        columns: (1fr, 1fr),
        [#line(length: 3cm, stroke: 0.5pt)],
        [#text(size: 12pt)[
            д.т.н., профессор \
            Новоселова О.В.
        ]]
      )
    ]],

    [#align(left)[
      #text(size: 12pt)[
        Научный руководитель
      ]
    ]],
    [#align(right + bottom)[
      #grid(
        columns: (1fr, 1fr),
        [#line(length: 3cm, stroke: 0.5pt)],
        [#text(size: 12pt)[
            д.т.н., профессор \
            Бибиков О.Д.
        ]]
      )
    ]],

    [#align(left)[
      #text(size: 12pt)[
        Студент
      ]
    ]],
    [#align(right + bottom)[
      #grid(
        columns: (1fr, 1fr),
        [#line(length: 3cm, stroke: 0.5pt)],
        [#text(size: 12pt)[
            Прытков Д.С.
        ]]
      )
    ]]
  )

  #align(bottom)[
    #text(weight: "bold")[Москва 2027 г.]
  ]
]

#pagebreak()

// Титульный лист — страница 1 (без печатаемого номера); эта и следующие
// страницы нумеруются со 2.
#set page(numbering: "1")
#counter(page).update(2)

#structural("Содержание", outlined: false)
#block[
  #set par(first-line-indent: 0pt, leading: 0pt, spacing: 0pt)
  #outline(title: none, indent: auto)
]

#pagebreak()
#include "chapters/abbreviations.typ"

#pagebreak()

#include "chapters/introduction.typ"
#pagebreak()
#include "chapters/chapter1.typ"
#pagebreak()
#include "chapters/chapter2.typ"
#pagebreak()
#include "chapters/chapter3.typ"
#pagebreak()
#include "chapters/chapter4.typ"
#pagebreak()
#include "chapters/conclusion.typ"

#pagebreak()

#structural("Список использованных источников")
#bibliography("references/bibliography.bib", title: none, style: "gost-r-705-2008-numeric")
