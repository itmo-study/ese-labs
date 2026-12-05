#import "/f-table.typ": f-table

== Метод UCP для существующего проекта

Для определения фактора продуктивности использован ранее завершённый проект с фактической трудоёмкостью 350 человеко-часов.

#f-table(
  caption: "Сценарии использования",
  path:  path("/files/data2.xlsx"),
  sheet-index: 6,
  columns: "A,B,C,D"
)

#figure(caption: [UseCase-диаграмма существующего проекта])[
  #image("/files/dbd.png", height: 70%)
]

#f-table(
  caption: "Результаты расчётов UAW",
  path:  path("/files/data2.xlsx"),
  sheet-index: 7,
  columns: "A,B,C,D,E"
)

#f-table(
  caption: "Результаты расчётов UUCW",
  path:  path("/files/data2.xlsx"),
  sheet-index: 8,
  columns: "A,B,C,D,E"
)

#f-table(
  caption: "Результаты расчётов TCF",
  path:  path("/files/data2.xlsx"),
  sheet-index: 9,
  columns: "A,B,C,D,E"
)

#f-table(
  caption: "Результаты расчётов ECF",
  path:  path("/files/data2.xlsx"),
  sheet-index: 10,
  columns: "A,B,C,D,E"
)

Размер проекта составил 58,84 UCP, а рассчитанный фактор продуктивности --- 5.95 человеко-часа/UCP.

Применение полученного коэффициента к оцениваемому сайту дало трудоёмкость 584.10 человеко-часа.

=== Формулы и сокращения

- $"ILF"$ --- Internal Logic Files
- $"EIF"$ --- External Interface Files
- $"DET"$ --- Data Element Type
- $"RET"$ --- Record Element Type
- $"EI"$ --- External Input
- $"EO"$ --- External Output
- $"EQ"$ --- External Inquiries
- $"FTR"$ --- File Type Referenced
- $"DI"$ --- Degree of Influence
- $"TDI"$ --- Total Degree of Influence
- $"DFP"$ --- Development Functional Point
- $"CFP"$ --- Conversion Functional Point