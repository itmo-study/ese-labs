#import "/f-table.typ": f-table

== Метод UCP для веб-проекта

Для проекта выделено 14 вариантов использования и 3 типа акторов. С учётом технических и организационных факторов размер проекта составил 98,20 UCP.

#f-table(
  caption: "Сценарии использования",
  path:  path("/files/data2.xlsx"),
  sheet-index: 0,
  columns: "A,B,C,D"
)

#figure(caption: [UseCase-диаграмма веб-проекта])[
  #image("/files/ozonpharm.png", height: 80%)
]

#f-table(
  caption: "Результаты расчётов UAW",
  path:  path("/files/data2.xlsx"),
  sheet-index: 1,
  columns: "A,B,C,D,E"
)

#f-table(
  caption: "Результаты расчётов UUCW",
  path:  path("/files/data2.xlsx"),
  sheet-index: 2,
  columns: "A,B,C,D,E"
)

#f-table(
  caption: "Результаты расчётов TCF",
  path:  path("/files/data2.xlsx"),
  sheet-index: 3,
  columns: "A,B,C,D,E"
)

#f-table(
  caption: "Результаты расчётов ECF",
  path:  path("/files/data2.xlsx"),
  sheet-index: 4,
  columns: "A,B,C,D,E"
)

=== Формулы и сокращения

#linebreak()

$"UUCP" = "UUCW" + "UAW"$

$"UCP" = "UUCP" * "TCF" * "ECF" * "PF"$

- $"UCP"$ --- Use Case Points
- $"UUCP"$ --- Unadjusted Use Case Points
- $"TCF"$ --- Technical Complexity Factor
- $"ECF"$ --- Environment Complexity Factor
- $"PF"$ --- Productivity Factor
- $"UUCW"$ --- Unadjusted Use Case Weight
- $"UAW"$ --- Unadjusted Actor Weight
