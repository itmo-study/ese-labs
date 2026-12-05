#import "/imports.typ": tri

#import "@preview/rexllent:0.4.1": xlsx-parser

#let landscape(body) = page(flipped: true, body)

= Бюджет проектной команды

== Основные параметры для расчетов

Бюджет проектной команды был рассчитан с учетом следующих параметров:
- Организационная форма  --- "ООО"
- Основной ОКВЭД --- "62.01 --- разработка ПО"
- Категория предприятия --- "Микропредприятие (МСП)"
- Аккредитация --- Нет
- Налогообложение --- "УСН \"Доходы\""
- Команда --- 5 специалистов уровня Middle
- Трудоемкость --- 750 человеко-часов
- Продолжительность --- 8 недель
- Офис --- Арендуемый, Санкт-Петербург
- Прибыль --- 20% от себестоимости после налога
- Подрядчики --- Бухгалтерия и юридическое сопровождение
- Оборудование --- Собственное, с амортизацией
- Расчетный период законодательства --- 2026 год

// #pagebreak()
// == Использованные формулы

// Стоимость человеко-часа специалиста:
// $ R_i = S_i / H $

// Расходы на оплату труда специалиста:
// $ Z_i = R_i dot T_i $

// Фонд оплаты труда:
// $ Z = sum_i Z_i $

// Налог на доходы физических лиц:
// $ N_i = Z_i dot 0.13 $

// Порог применения пониженного тарифа страховых взносов:
// $ L = 1.5 dot "МРОТ" $

// Страховые взносы на одного специалиста:
// $ V_i = (0.30 L + 0.15 (S_i - L) + 0.002 S_i) dot T_i / H $

// Суммарные страховые взносы:
// $ V = sum_i V_i $

#pagebreak()


#landscape[
  == Расчеты
  
  #figure(caption: [Расчет оплаты труда и налогов и страховых взносов.])[
    #set text(size: 12pt)
    #xlsx-parser(
      read("../assets/estimation.xlsx", encoding: none),
      sheet-index: 3,
      parse-table-style: false,
      parse-font: false,
      parse-stroke: false,
      stroke: 0.15pt + black,
      // columns: (auto, 2fr, 1fr, 1fr, 1fr),
    )
  ] <table-01:02>
]

#figure(caption: [Сводный бюджет проекта с учетом затрат на аренду, оборудование и подрядчиков.])[
  #set text(size: 12pt)
  #xlsx-parser(
    read("../assets/estimation.xlsx", encoding: none),
    sheet-index: 5,
    parse-table-style: false,
    parse-font: false,
    parse-stroke: false,
    stroke: 0.15pt + black,
    // columns: (auto, 2fr, 1fr, 1fr, 1fr),
  )
] <table-02:02>

#figure(caption: [Расчет коммерческой стоимости проекта.])[
  #set text(size: 12pt)
  #xlsx-parser(
    read("../assets/estimation.xlsx", encoding: none),
    sheet-index: 7,
    parse-table-style: false,
    parse-font: false,
    parse-stroke: false,
    stroke: 0.15pt + black,
    // columns: (auto, 2fr, 1fr, 1fr, 1fr),
  )
] <table-03:02>

== Коммерческое предложение

#tri.table(read("../assets/tables/offer.table.md"), caption: [#text("Коммерческое предложение на разработку и внедрение корпоративного веб-сайта: состав работ, сроки, стоимость и условия приемки")]) <offer:table>
