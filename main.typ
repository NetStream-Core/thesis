// Приближение к ГОСТ 7.32 (Times New Roman 14pt, полуторный интервал, поля
// 30/15/20/20 мм) — сверить с точными методическими указаниями кафедры перед
// нормоконтролем (T11).
#set text(lang: "ru", font: "Times New Roman", size: 14pt)
#set par(leading: 1em, justify: true)
#set page(paper: "a4", margin: (left: 30mm, right: 15mm, top: 20mm, bottom: 20mm))

// Титульный лист учитывается в общей нумерации страниц, но номер на нём не
// печатается — стандартное требование ГОСТ 7.32.
#set page(numbering: none)

#align(center)[
  #image("assets/common/logo.png", width: 5cm)
  #text(weight: "bold", size: 14pt)[
    МИНОБРНАУКИ РОССИИ
  ]

  #text(weight: "bold", size: 12pt)[
    федеральное государственное бюджетное образовательное учреждение высшего образования
  ]

  #text(weight: "bold", size: 12pt)[
    "Московский государственный технологический университет "СТАНКИН"
  ]

  #block(width: 100%, [
    #align(center)[
      #text(weight: "bold", size: 12pt)[
        (ФГБОУ ВО "МГТУ "СТАНКИН")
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
  ),

  #align(bottom)[
    #text(weight: "bold")[Москва 2027 г.]
  ]
]

#pagebreak()

// Титульный лист — страница 1 (без печатаемого номера); эта и следующие
// страницы нумеруются со 2.
#set page(numbering: "1")
#counter(page).update(2)

#outline(title: "Оглавление", indent: auto)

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

// TODO (T4/T11): style: "ieee" — временный, встроенный в typst стиль цитирования.
// Заменить на ГОСТ Р 7.0.5-2008, когда будет выбран конкретный CSL-файл.
#bibliography("references/bibliography.bib", title: "Список литературы", style: "ieee")
