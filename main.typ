#set text(lang: "ru")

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
